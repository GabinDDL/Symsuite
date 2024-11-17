open Js_of_ocaml
module Html = Dom_html

let js = Js.string

let main _ =
  let document = Html.window##.document in
  let body = document##.body in
  (* creaton of the image canvas*)
  let img = Html.createImg document in
  (* creation of the texte canvas *)  
  let p = Html.createCanvas document in

  (* set the texte canvas *)
  p##.width := 300;
  p##.height :=  150;
  let context = (p##getContext Html._2d_) in 
  context##fillText (js "Hello World") 0. 10.;
  context##strokeRect 0. 0. 300. 150.; 

  (* set the image canvas *)
  img##.style##.position := Js.string "absolute"; (* define with absolute positon *)
  img##.style##.top := Js.string "100px";         
  img##.style##.left := Js.string "200px";
  img##.src := (js "../../../resources/readme/allies.png") ;
  img##.width := 400;
  img##.height := 300;


  (* add the canvas to the body *)
  Dom.appendChild body img;
  Dom.appendChild body p ;
  Js._true 

let _ =
  (* function done when onload the window *)
  Html.window##.onload := Html.handler main
