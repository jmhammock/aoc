type direction =
  | Left of int
  | Right of int

let parse s =
  let d = String.get s 0 in
  let len = String.length s - 1 in
  let sub = String.sub s 1 len in
  try
    let c = int_of_string sub in
    let m = if c > 99 then c mod 100 else c in
    match d with
    | 'L' -> Left m
    | _ -> Right m
  with
  | Failure _ -> raise (Failure s)
;;

let move d pos =
  let n =
    match d with
    | Left i -> pos - i
    | Right i -> pos + i
  in
  if n < 0 then n + 100 else if n > 99 then n - 100 else n
;;

let solve input =
  let rec aux l pos acc =
    match l with
    | [] -> acc
    | hd :: tl ->
      let new_pos = move hd pos in
      let new_acc = if new_pos = 0 then acc + 1 else acc in
      aux tl new_pos new_acc
  in
  let dirs = ListLabels.map ~f:(fun d -> parse d) input in
  aux dirs 50 0
;;
