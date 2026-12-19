# Lay out the selected nodes in a grid: in the order they read - top to bottom, then left to right - as near square as their count allows, each cell as big as the biggest of them and a gap, from where the selection's top left corner was.
# Automate Editor, with a document in front and some of its nodes selected. One Ctrl+Z puts them back.
import math

gap = 40
nodes = sorted(Editor.ActiveDocument.Selection, key=lambda node: (node.Y, node.X))
if len(nodes) < 2:
    print("Select two nodes or more to lay out.")
else:
    columns = math.ceil(math.sqrt(len(nodes)))
    # A node not drawn yet reads 0 wide; 200 by 80 is a node's usual size.
    width = max(max(node.Width for node in nodes), 200) + gap
    height = max(max(node.Height for node in nodes), 80) + gap
    left = min(node.X for node in nodes)
    top = min(node.Y for node in nodes)
    for index, node in enumerate(nodes):
        node.MoveTo(left + index % columns * width, top + index // columns * height)
    print(f"Laid out {len(nodes)} nodes in {columns} columns.")
