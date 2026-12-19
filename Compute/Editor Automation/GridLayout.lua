-- Lay out the selected nodes in a grid: in the order they read - top to bottom, then left to right - as near square as their count allows, each cell as big as the biggest of them and a gap, from where the selection's top left corner was.
-- Automate Editor, with a document in front and some of its nodes selected. One Ctrl+Z puts them back.
local gap = 40
local nodes = Editor.ActiveDocument.Selection
table.sort(nodes, function(a, b)
  if a.Y ~= b.Y then return a.Y < b.Y end
  return a.X < b.X
end)
if #nodes < 2 then
  print("Select two nodes or more to lay out.")
else
  local columns = math.ceil(math.sqrt(#nodes))
  -- A node not drawn yet reads 0 wide; 200 by 80 is a node's usual size.
  local width, height = 200, 80
  local left, top = math.huge, math.huge
  for _, node in ipairs(nodes) do
    width = math.max(width, node.Width)
    height = math.max(height, node.Height)
    left = math.min(left, node.X)
    top = math.min(top, node.Y)
  end
  for index, node in ipairs(nodes) do
    local slot = index - 1
    node:MoveTo(left + slot % columns * (width + gap), top + math.floor(slot / columns) * (height + gap))
  end
  print("Laid out " .. #nodes .. " nodes in " .. columns .. " columns.")
end
