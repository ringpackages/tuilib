---
title: Widgets
lead: The base widget and the labels, buttons, text boxes, lists, bars, grid and tree view.
---

## TUIWidget Class

The base class of the widgets: `new TUIWidget(oKernel, nX, nY, nWidth, nHeight)`.

| Attribute | Description |
|-----------|-------------|
| `nX`, `nY`, `nWidth`, `nHeight` | Position and size |
| `cText` | Text |
| `nFgColor`, `nBgColor` | Colors (default: white on blue) |
| `lVisible` | Visible (default: true) |
| `lEnabled` | Enabled (default: true) |
| `lFocused` | Has the focus |
| `lFocusable` | Can receive the focus (false for labels, rectangles and progress bars) |

| Method | Description |
|--------|-------------|
| `draw()` | Draw the widget |
| `handleEvent(oEvent)` | Handle a keyboard or mouse event; returns true if handled |
| `setText(cValue)` | Set the text (call `draw()` to show it) |
| `show()` | Show and draw the widget |
| `hide()` | Hide the widget |

## TUILabel Class

Single line text, cut to the label width. Labels can't receive the focus.

## TUIButton Class

Activated by Enter, Space or a mouse click.

| Member | Description |
|--------|-------------|
| `setOnClick(cHandler)` | Set the click handler `func { ... }` |
| `nNormalFgColor`, `nNormalBgColor` | Colors (black on grey) |
| `nFocusedFgColor`, `nFocusedBgColor` | Colors when focused (white on light blue) |
| `nPressedFgColor`, `nPressedBgColor` | Colors while pressed (white on blue) |

## TUITextBox Class

Single line input. Keys: printable characters, Backspace, Delete, Left, Right, Home, End.

| Member | Description |
|--------|-------------|
| `cText` | The text |
| `nCursorPos` | Cursor position (0 = before the first character) |
| `nMaxLength` | Maximum length (default: 50) |
| `showCursor()` | Move the terminal cursor to the text box |

## TUIEditBox Class

Multi-line text editor with scrolling.

| Member | Description |
|--------|-------------|
| `setText(cValue)` | Set the text (lines are separated by `nl`) |
| `getText()` | Return the text |
| `setEnterMode(lMovesDown)` | true: Enter moves to the next line (default); false: Enter splits the line |
| `aLines` | The lines |
| `nCursorX`, `nCursorY` | Cursor column and line (0-based) |
| `nMaxLength` | Maximum line length (default: 1000) |

## TUICheckBox Class

Toggled by Space, Enter or a mouse click.

| Member | Description |
|--------|-------------|
| `setChecked(lValue)` | Check or uncheck (call `draw()` to show it) |
| `lChecked` | Checked state |

## TUIListBox Class

Scrollable list. Keys: Up, Down, Home, End, Page Up, Page Down.

| Member | Description |
|--------|-------------|
| `addItem(cItem)` | Add an item |
| `getSelected()` | Return the selected item (empty string if none) |
| `aItems` | The items |
| `nSelectedIndex` | Selected item (1-based, 0 = none) |

## TUIComboBox Class

Selector that shows one item. Up/Down/Home/End change the item; a mouse click selects the next item.

| Member | Description |
|--------|-------------|
| `addItem(cItem)` | Add an item |
| `getSelected()` | Return the selected item |
| `aItems`, `nSelectedIndex` | The items and the selected item (1-based) |

## TUIRectangle Class

Display-only rectangle.

| Member | Description |
|--------|-------------|
| `setBorderStyle(cStyle)` | `"single"` or `"double"` (`+`, `-`, `\|`), `"thick"` (`#`), or `"none"` |
| `setFilled(lIsFilled, nChar)` | Fill the inside with a character code (`NULL` keeps the current character) |
| `setCornerChar(nChar)` | Character code for the corners (0 = default) |

These methods draw the rectangle.

## TUIProgressBar Class

Display-only progress bar: `[=====-----] 50%`.

| Member | Description |
|--------|-------------|
| `setValue(nNewValue)` / `getValue()` | Value (limited to the range) |
| `setRange(nMin, nMax)` | Range (default: 0 to 100) |
| `getPercentage()` | Percentage (0 to 100) |
| `lShowPercentage` | Show the percentage (default: true) |
| `cFillChar`, `cEmptyChar` | Bar characters (`=` and `-`) |
| `nBarFgColor`, `nBarBgColor` | Bar colors |

## TUISpinner Class

Numeric input: `[-] 10 [+]`. Keys: Left/`-` (decrement), Right/`+` (increment), digits or Enter (edit the value, Enter confirms, ESC cancels).

| Member | Description |
|--------|-------------|
| `setValue(nNewValue)` / `getValue()` | Value (limited to the range) |
| `setRange(nMin, nMax)` | Range (default: 0 to 100) |
| `increment()` / `decrement()` | Change the value by `nStep` |
| `nStep` | Step (default: 1) |

## TUIHScrollBar and TUIVScrollBar Classes

Scroll bars (the horizontal bar is one row high, the vertical bar is one column wide). Keys: arrows, Home, End, Page Up, Page Down; click the arrows or the track.

| Member | Description |
|--------|-------------|
| `setValue(nNewValue)` / `getValue()` | Value (limited to the range) |
| `setRange(nMin, nMax)` | Range (default: 0 to 100) |
| `setOnChange(cHandler)` | Handler `func nValue { ... }` called when the value changes |
| `nPageSize` | Page Up/Page Down step (default: 10) |

## TUIGrid Class

Data grid. Keys: arrows, Home, End, Page Up, Page Down, Enter (edit the cell; Enter saves, ESC cancels). A click selects a cell; a click on the selected cell edits it.

| Member | Description |
|--------|-------------|
| `addColumn(cColName, nColWidth)` | Add a column |
| `addRow(aRowData)` | Add a row (list of strings) |
| `setCell(nRow, nCol, cValue)` / `getCell(nRow, nCol)` | Cell value (0-based indexes) |
| `clearData()` | Remove all the rows |
| `nCurrentRow`, `nCurrentCol` | Selected cell (0-based) |
| `lShowHeaders`, `lShowRowNumbers` | Show the column headers and the row numbers (default: true) |
| `lEditable` | Allow editing (default: true) |
| `nRowNumberWidth` | Row number column width (default: 4) |
| `aColumns`, `aRows` | Columns (`[name, width]`) and rows |

Colors: `nGridFgColor`, `nGridBgColor`, `nHeaderFgColor`, `nHeaderBgColor`, `nSelectedFgColor`, `nSelectedBgColor`, `nEditFgColor`, `nEditBgColor`.

## TUITreeNode and TUITreeView Classes

Tree view. Keys: Up, Down, Left (collapse or go to the parent), Right (expand or go to the first child), Enter/Space (toggle), Home, End, Page Up, Page Down. A click on `[+]`/`[-]` toggles a node.

| TUITreeNode Member | Description |
|--------------------|-------------|
| `new TUITreeNode(cText)` | Create a node |
| `addChild(oNode)` | Add a child node; returns it |
| `addChildText(cText)` | Create and add a child node; returns it |
| `hasChildren()` | Check if the node has children |
| `expand()` / `collapse()` / `toggle()` | Expand or collapse the node |
| `expandAll()` / `collapseAll()` | Expand or collapse the node and its descendants |
| `cText`, `aChildren`, `oParent`, `nLevel`, `lExpanded` | Node data |
| `vData` | Custom data |

| TUITreeView Member | Description |
|--------------------|-------------|
| `addRootNode(oNode)` / `addRootText(cText)` | Add a root node; returns it |
| `updateVisibleNodes()` | Update the tree after changing nodes directly |
| `getSelectedNode()` | Return the selected node (`NULL` if none) |
| `expandAll()` / `collapseAll()` | Expand or collapse all the nodes and draw the tree |
| `nSelectedIndex` | Selected node index in the visible nodes (0-based) |

Colors: `nNodeFgColor`, `nNodeBgColor`, `nSelectedFgColor`, `nSelectedBgColor`, `nExpanderFgColor`.

