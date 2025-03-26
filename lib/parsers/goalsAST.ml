type goal_element = Fire | Water | Leaf | Dark | Light
type goal_enemy = Basic | Boss

type goal =
  | Obstacle of int
  | Enemy of (goal_enemy * int)
  | Element of (goal_element * int)
