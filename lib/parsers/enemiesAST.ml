type enemy_category = Boss | Basic
type enemy_element = Fire | Water | Leaf | Dark | Light

type enemy_characteristic =
  | Name of string
  | Category of enemy_category
  | Level of int

type enemy = {
  name : string;
  category : enemy_category;
  level : int;
  element1 : enemy_element;
  element2 : enemy_element option;
}
