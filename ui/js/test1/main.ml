open Js_of_ocaml
module Html = Dom_html
module Js = Js_of_ocaml.Js (* Ajout de l'importation du module Js *)

let global = ref 0
let js = Js.string

let main _ =
  let document = Html.window##.document in
  let body = document##.body in

  (* Création du canvas pour l'image *)
  let img = Html.createImg document in

  (* Création du canvas pour le texte *)
  let p = Html.createCanvas document in

  (* Création d'un bouton *)
  let button = Html.createButton document in

  let button2 = Html.createButton document in

  let button3 = Html.createButton document in

  let audio = Html.createAudio document in

  (* Configuration du canvas pour le texte *)
  p##.width := 300;
  p##.height := 150;
  let context = p##getContext Html._2d_ in
  context##fillText (js "Hello World ! ") 10. 10.;
  context##strokeRect 0. 0. 300. 150.;

  (* Configuration du canvas pour l'image *)
  img##.style##.position := Js.string "absolute";
  (* Position absolue *)
  img##.style##.top := Js.string "400px";
  img##.style##.left := Js.string "800px";
  img##.src := js "bonus.png";
  img##.width := 350;
  img##.height := 100;

  let _ =
    img##.onclick :=
      Html.handler (fun _ ->
          let current_top = img##.style##.top in
          let current_left = img##.style##.left in

          (* Convertir les valeurs en chaînes de caractères en entiers *)

          (* Convertir les valeurs en chaînes de caractères *)
          let current_top_string = Js.to_string current_top in
          let current_left_string = Js.to_string current_left in

          let current_top_value =
            int_of_string
              (String.sub current_top_string 0
                 (String.length current_top_string - 2))
          in
          let current_left_value =
            int_of_string
              (String.sub current_left_string 0
                 (String.length current_left_string - 2))
          in

          (* Déplacer l'image : augmenter la position de 50px *)
          img##.style##.top
          := js
               (string_of_int
                  (((current_top_value + Random.int 100) mod 600) + 100));
          img##.style##.left
          := js
               (string_of_int
                  (((current_left_value + Random.int 100) mod 800) + 100));
          Js._true
          (* Retourner true pour indiquer que l'événement a été traité *))
  in

  (* Configuration du canvas pour les boutons *)
  button##.innerHTML := js "Click Me!";
  (* Texte du bouton *)
  button2##.innerHTML := js "Start song!";
  button3##.innerHTML := js "unmute";

  (* Configuration du canvas pour le son *)
  audio##.src := js "guitar.mp3";
  audio##.preload := js "auto";
  audio##play;

  (* probleme le son ne se lance pas *)

  (* Gestionnaire d'événement pour lesbouton *)
  let _ =
    button##.onclick :=
      Html.handler (fun _ ->
          context##.fillStyle := Js.string "red";
          (* Changer la couleur du texte en rouge *)
          context##fillRect 0. 0. 300. 150.;
          context##.fillStyle := Js.string "black";
          context##.font :=
            Js.string (string_of_int ((!global + 10) mod 30) ^ "px Arial");
          context##fillText
            (js ("Hello World ! " ^ string_of_int !global))
            10.
            (10. +. float_of_int !global);
          context##strokeRect 0. 0. 300. 150.;
          global := !global + 1;
          Js._true
          (* Retourner true pour indiquer que l'événement a été traité *))
  in

  let _ =
    button2##.onclick :=
      Html.handler (fun _ ->
          audio##play;
          audio##.currentTime := 0.;
          Js._true
          (* Retourner true pour indiquer que l'événement a été traité *))
  in

  let _ =
    button3##.onclick :=
      Html.handler (fun _ ->
          (match Js.to_bool audio##.muted with
          | true ->
              audio##.muted := Js._false;
              audio##play;
              button3##.innerHTML := js "mute"
          | _ ->
              audio##.muted := Js._true;
              button3##.innerHTML := js "unmute");
          Js._true
          (* Retourner true pour indiquer que l'événement a été traité *))
  in

  (* Ajout des elements au body *)
  Dom.appendChild body img;
  Dom.appendChild body p;
  Dom.appendChild body button;
  Dom.appendChild body button2;
  Dom.appendChild body button3;
  Dom.appendChild body audio;

  Js._true

let _ =
  (* Fonction exécutée lorsque la fenêtre est complètement chargée *)
  Html.window##.onload := Html.handler main
