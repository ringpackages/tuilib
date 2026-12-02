---
title: Getting started
lead: Install the package, see what it makes and write the first program.
---

## Install

Install the package with **RingPM**, the Ring package manager, in one step:

```bash
ringpm install tuilib from ringpackages
```

The package needs the RogueUtil extension (`ringrogueutil`), which is installed with it.

## Screen shots

![Screen Shot 1](img/tuilib_shot1.png)

![Screen Shot 2](img/tuilib_shot2.png)

![Screen Shot 3](img/tuilib_shot3.png)

![Screen Shot 4](img/tuilib_shot4.png)

![Screen Shot 5](img/tuilib_shot5.png)

![Screen Shot 6](img/tuilib_shot6.png)

## Quick start

```ring
load "tuilib.ring"

# Global variables (used by the event handlers)
oAppKernel = NULL
oAppTxtName = NULL
oAppStatusBar = NULL

oAppKernel = new TUIKernel()
oAppKernel.clear()
oAppKernel.enableMouse()
oAppEventManager = new TUIEventManager(oAppKernel)

oAppWindow = new TUIWindow(oAppKernel, 2, 2, 50, 10, "Hello - ESC: Exit")

oAppLabel = new TUILabel(oAppKernel, 4, 4, 10, 1)
oAppLabel.setText("Name:")

oAppTxtName = new TUITextBox(oAppKernel, 12, 4, 30, 1)
oAppTxtName.setText("Sample User")

oAppButton = new TUIButton(oAppKernel, 12, 6, 12, 1)
oAppButton.setText("Say Hello")
oAppButton.setOnClick(func {
	oAppStatusBar.setText(oAppKernel.fixedWidth("Hello, " + oAppTxtName.cText, 50))
	oAppStatusBar.draw()
})

oAppStatusBar = new TUILabel(oAppKernel, 2, 12, 50, 1)
oAppStatusBar.nFgColor = BLACK
oAppStatusBar.nBgColor = GREY
oAppStatusBar.setText(oAppKernel.fixedWidth("TAB: Next widget | Enter: Click", 50))

oAppWindow.addChild(oAppLabel)
oAppWindow.addChild(oAppTxtName)
oAppWindow.addChild(oAppButton)
oAppWindow.draw()
oAppStatusBar.draw()

oAppEventManager.registerWidget(oAppTxtName)
oAppEventManager.registerWidget(oAppButton)
oAppEventManager.setFocus(oAppTxtName)
oAppEventManager.run()		# Returns when ESC is pressed

oAppKernel.restoreTerminal()
```

## Notes

- Positions are console columns and rows (starting from 1); sizes are in characters
- Each widget takes the kernel as the first parameter: `new TUIButton(oKernel, nX, nY, nWidth, nHeight)`
- Event handlers are anonymous functions (`func { ... }`); they can't see the local variables of the function that created them, so use global variables for the widgets they change
- Give global variables names that the library doesn't use (the samples use the `oApp` prefix): a library method that assigns a local variable with the same name would change the global variable
- Container methods (`addChild()`, `registerWidget()`, etc.) keep a reference to the widget (not a copy), so pass the widget variable itself, not a list item like `[oWidget1, oWidget2][1]`
- Colors are the RogueUtil color constants: `BLACK`, `BLUE`, `GREEN`, `CYAN`, `RED`, `MAGENTA`, `BROWN`, `GREY`, `DARKGREY`, `LIGHTBLUE`, `LIGHTGREEN`, `LIGHTCYAN`, `LIGHTRED`, `LIGHTMAGENTA`, `YELLOW`, `WHITE`
- Key codes are the RogueUtil key constants (`KEY_UP`, `KEY_ENTER`, `KEY_F2`, etc.) and the character codes; Backspace is `TUI_KEY_BACKSPACE` (8) and TAB is `TUI_KEY_TAB` (9) on all platforms
- Call `restoreTerminal()` before the program ends: on Linux/macOS it also stops the mouse reports and restores the terminal settings
- If a program stops with a runtime error on Linux/macOS, the terminal keeps the program settings (no echo, mouse reports); type `reset` and press Enter to restore it

---
