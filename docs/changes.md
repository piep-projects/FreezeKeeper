# Changes and open decisions

This is a product-level record for the local FreezeKeeper test. Each implemented change has its operating instructions in the linked guide page. This is not a release log for the upstream project or the production Home Assistant Green.

## Implemented by 7 December 2026

| Area | Improvement | Guide |
| --- | --- | --- |
| Saved labels | Packages can be saved without a printer; each has a persistent PNG, inventory thumbnail, preview, and local direct link. Category text is clipped inside its label cell. | [Labels](labels.md) |
| Printing | Direct Brother printing stays visible and gives a setup hint when no printer is configured. Browser printing uses the normal print dialog; selected labels can be printed together. | [Labels](labels.md) |
| Inventory | Live description search, per-column filters, and sorting update the rows without rebuilding the whole view or resetting its scroll position. | [Inventory](inventory.md) |
| Columns | Optional columns are stored per Home Assistant user; checkbox and description stay visible. The columns popup closes on outside click or Escape. | [Inventory](inventory.md) |
| Selection | The header checkbox selects only visible filtered rows, indicates none/some/all, and is aligned with row checkboxes. Footer actions apply to all selected packages. | [Inventory](inventory.md) |
| Actions | A small monochrome wrench and a right-click context menu expose the same row actions. The footer has actions for selected entries; Escape closes menus and the label preview. | [Inventory](inventory.md) |
| Editing | Selected packages can be edited together. Invalid selections reject the entire change; category/date changes recalculate best-before dates and edited labels get a fresh URL. | [Inventory](inventory.md) |

## Separate label-template experiment

Normal and dark SVG templates, a browser font picker, and a `resvg_py` rendering prototype were tried outside FreezeKeeper. They have not replaced the Pillow renderer or become a user setting. The label workflow above continues to use saved PNGs.

## Open decisions and checks

- Decide whether both the inline wrench actions and right-click context menu should remain.
- Replace the immediate-withdrawal QR with a product page and explicit confirmation; decide how existing printed labels will behave.
- Decide whether the SVG templates and custom fonts should become part of saved-label generation. They are currently only a prototype.
- Verify browser and Brother printing with real hardware, and test a bulk withdrawal with disposable entries.
- Decide when older versioned PNGs may be cleaned up without breaking saved direct links.

Development details and validation are kept with the local project handover. The production Home Assistant Green has not received these changes.
