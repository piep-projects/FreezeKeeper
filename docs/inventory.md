# Inventory and bulk editing

Open the **FreezeKeeper** panel in Home Assistant and choose **Gesamtbestand** to see active packages.

## Find and select packages

The search field filters the description while you type, without rebuilding the entire view or jumping to the top. The fields below column headings provide additional filters; click a heading to change the sort order. **Spalten** lets you hide optional columns. Checkbox and description stay visible. Column choices are stored in this browser for the current Home Assistant user. Clicking outside the columns popup or pressing Escape closes it.

Select individual packages with their checkboxes. The header checkbox selects or clears only the rows currently visible after filtering. It shows an empty box, a check, or a dash for none, all, or some visible rows selected. A selection made before changing the filter remains selected; the footer count and actions include those hidden selections.

![Filtered inventory with two of three sample rolls selected](images/inventory-selection.jpg)

## Move several packages to another freezer unit

1. Search for the description, for example **Brötchen**.
2. Select the packages to move. Use the header checkbox if all visible matches should move.
3. Choose **Bearbeiten** in the footer.
4. Choose the destination under **Gefriereinheit** and leave other fields unchanged.
5. Choose **Änderungen speichern**.

The dialog shows the total number of selected packages. It can also change **Beschreibung**, **Kategorie**, **Portionen**, and **Einfrierdatum** for all of them. Empty fields remain unchanged. Changing category or frozen date recalculates both best-before dates. Package IDs and the `x/y` numbering stay the same.

![Bulk edit dialog with a destination freezer unit selected](images/bulk-edit.jpg)

FreezeKeeper validates the whole selection before saving. If one package is missing or already withdrawn, none of the selected packages changes. An error leaves the dialog values and selection in place. **Abbrechen** or Escape closes the dialog without saving.

## Other actions

The small wrench at the end of a row opens its actions. On a computer, right-clicking the row opens the same actions as a context menu. Clicking the description does not open a menu. Escape closes an open preview, context menu, row actions, or column menu, one layer at a time.

When one or more packages are selected, the footer offers **Bearbeiten**, **Entnehmen**, **Direkt drucken**, **Drucken**, **Etikett öffnen**, and **Aufheben**. Withdrawal asks for confirmation. See [Labels and printing](labels.md) for the three label actions.
