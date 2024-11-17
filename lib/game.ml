open Enemy
open Plateau
open Goal
open Stack
open Coordinatestack

type game_profil = {
  id : int;
  name : string;
  board : board;
  enemies : enemy list;
  goals : goal list;
  nb_moves : int;
}

type game = {
  profil : game_profil;
  tiles_stack : CoordinateStack.stack;
  player : player_ingame;
}


