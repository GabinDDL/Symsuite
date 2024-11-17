open Coordinate
open Stack

module CoordinateStack = Stack (struct
  type t = coordinate
end)
