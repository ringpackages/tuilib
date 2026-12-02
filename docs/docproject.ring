# The documentation of TUILib, made with ringdoc:
#
#     cd docs
#     ringdoc build
#     ringdoc pdf
#     ringdoc check

aDocProject = [
	:name = "TUILib",
	:tagline = "Terminal User Interface for Ring",
	:logo = "T",
	:description = "Terminal User Interface widgets for the Ring programming language: windows, menus, a data grid, a tree view and a window manager that run inside the console, using RogueUtil",
	:footer = "TUILib - Terminal User Interface for Ring, made with ringdoc.",
	:source = "src",
	:output = "site",
	:root = "..",
	:pages = [
		["index","Overview","Start"],
		["getting-started","Getting started","Start"],
		["samples","Samples","Start"],
		["api-core","Kernel and events","API reference"],
		["api-widgets","Widgets","API reference"],
		["api-containers","Windows, tabs and menus","API reference"]
	]
]
