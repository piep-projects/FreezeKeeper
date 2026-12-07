# Labels and printing

## Save first, print later

**Speichern** records each package even when no printer is configured. FreezeKeeper saves a PNG label for each package and shows a clickable thumbnail in the inventory. **Etikett öffnen** displays the saved label; for one label, the preview also shows a direct link that another computer on the local network can open without signing in to Home Assistant. Escape closes the preview.

| Action | Result |
| --- | --- |
| **Direkt drucken** | Sends the label to the configured Brother printer. The action stays visible without a printer and then shows a setup hint. |
| **Drucken** | Opens the browser's normal print dialog for the saved label. Multiple selected labels are prepared as separate print pages. |
| **Etikett öffnen** | Opens the saved PNG preview without printing. |

These actions are available from the row wrench or right-click menu and from the footer for selected packages. Printing a real label on physical hardware has not yet been verified in this local test.

When an entry changes, FreezeKeeper gives its regenerated label a new URL so the browser does not show a cached old image. Existing PNGs and previously printed labels remain as they were.

Long category names are clipped inside the category cell of the saved label.

## Current QR behavior

The current QR code contains a webhook URL that immediately books withdrawal when opened. Anyone who can read that QR can trigger it, so keep current label links within the intended local network. A product page with explicit withdrawal confirmation is planned but has not been implemented.

## Template experiment

The normal and dark SVG templates and custom-font page are separate experiments. FreezeKeeper still renders saved labels with Pillow; the user-facing workflow above does not depend on those experiments.
