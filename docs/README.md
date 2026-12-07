# FreezeKeeper guide

This is the living draft of the FreezeKeeper manual. It describes the behavior implemented in the local Home Assistant test instance as of 7 December 2026. Keep the German button names as they appear in the interface.

## Use FreezeKeeper

- [Inventory and bulk editing](inventory.md): find entries, choose columns, select packages, move them together, and use row actions.
- [Labels and printing](labels.md): save labels without a printer, preview them, and choose a printing method.

## Project record

- [Changes and open decisions](changes.md) records each improvement as it becomes available and links to the relevant guide page.
- The existing `HANDBUCH.md` in the repository root still contains installation, dashboard, categories, and freezer-unit instructions. These topics can move here as the guide grows.
- `FDS.md` in the repository root remains the functional specification. The local test setup and implementation state are tracked separately from this user guide.

The screenshots use illustrative test entries and nonfunctional sample labels. They contain no operational QR code or credentials. The production Home Assistant Green has not received these changes.

When a behavior changes, update its guide page, add a short entry to [changes.md](changes.md), and replace any screenshot that no longer matches the interface.
