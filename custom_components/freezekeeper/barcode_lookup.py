"""Product lookup for a GTIN (EAN-13, EAN-8, UPC): own entries first, then Open Food Facts."""
from __future__ import annotations

import asyncio
import logging
import re
from typing import Any

import aiohttp
from homeassistant.core import HomeAssistant
from homeassistant.helpers.aiohttp_client import async_get_clientsession

from .store import FreezeKeeperStore

_LOGGER = logging.getLogger(__name__)

OFF_API = "https://world.openfoodfacts.org/api/v2/product/{gtin}.json"
OFF_TIMEOUT = aiohttp.ClientTimeout(total=10)
GTIN_RE = re.compile(r"^\d{8,14}$")


def normalize_gtin(value: str) -> str | None:
    """Digits only; None if it is not a plausible GTIN length."""
    digits = re.sub(r"\D", "", value or "")
    return digits if GTIN_RE.match(digits) else None


async def _lookup_openfoodfacts(hass: HomeAssistant, gtin: str, version: str) -> dict[str, Any] | None:
    lang = (hass.config.language or "en").split("-")[0].lower()
    fields = f"product_name,product_name_{lang},brands"
    session = async_get_clientsession(hass)
    headers = {"User-Agent": f"FreezeKeeper/{version} (https://github.com/piep-projects/FreezeKeeper)"}
    async with session.get(
        OFF_API.format(gtin=gtin), params={"fields": fields}, headers=headers, timeout=OFF_TIMEOUT
    ) as response:
        if response.status == 404:
            return None
        response.raise_for_status()
        data = await response.json(content_type=None)
    if data.get("status") != 1:
        return None
    product = data.get("product") or {}
    name = (product.get(f"product_name_{lang}") or product.get("product_name") or "").strip()
    if not name:
        return None
    brand = (product.get("brands") or "").split(",")[0].strip()
    return {"description": f"{name} ({brand})" if brand and brand.lower() not in name.lower() else name}


async def async_lookup_gtin(
    hass: HomeAssistant, store: FreezeKeeperStore, gtin: str, version: str
) -> dict[str, Any]:
    """Return {gtin, source, ...fields}. source: entry | openfoodfacts | none | error."""
    entry = store.get_latest_entry_by_gtin(gtin)
    if entry is not None:
        return {
            "gtin": gtin,
            "source": "entry",
            "entry_id": entry.id,
            "entry_date": entry.created_at.date().isoformat(),
            "description": entry.description,
            "category_id": entry.category_id,
            "portions": entry.portions,
            "freezer_unit": entry.freezer_unit,
        }
    try:
        product = await _lookup_openfoodfacts(hass, gtin, version)
    except (aiohttp.ClientError, asyncio.TimeoutError, ValueError) as exc:
        _LOGGER.warning("FreezeKeeper: Open Food Facts lookup for %s failed: %s", gtin, exc)
        return {"gtin": gtin, "source": "error", "error": str(exc) or exc.__class__.__name__}
    if product is None:
        return {"gtin": gtin, "source": "none"}
    return {"gtin": gtin, "source": "openfoodfacts", **product}
