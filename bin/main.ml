let () =
  let open Aoc in
  File.of_lines "input/day_1.txt" |> Day.One.solve |> Int.to_string |> print_endline
;;
