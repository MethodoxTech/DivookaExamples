// Lay out the selected nodes in a grid: in the order they read - top to bottom, then left to right - as near square as their count allows, each cell as big as the biggest of them and a gap, from where the selection's top left corner was.
// Automate Editor, with a document in front and some of its nodes selected. One Ctrl+Z puts them back.
double gap = 40;
var nodes = Editor.ActiveDocument.Selection
    .OrderBy(node => node.Y)
    .ThenBy(node => node.X)
    .ToArray();
if (nodes.Length < 2)
{
    Console.WriteLine("Select two nodes or more to lay out.");
}
else
{
    int columns = (int)Math.Ceiling(Math.Sqrt(nodes.Length));
    // A node not drawn yet reads 0 wide; 200 by 80 is a node's usual size.
    double width = Math.Max(nodes.Max(node => node.Width), 200) + gap;
    double height = Math.Max(nodes.Max(node => node.Height), 80) + gap;
    double left = nodes.Min(node => node.X);
    double top = nodes.Min(node => node.Y);
    for (int index = 0; index < nodes.Length; index++)
        nodes[index].MoveTo(left + index % columns * width, top + index / columns * height);
    Console.WriteLine($"Laid out {nodes.Length} nodes in {columns} columns.");
}
