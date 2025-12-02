let of_lines file = In_channel.with_open_text file In_channel.input_lines
let print_lines lines = List.iter (fun l -> print_endline l) lines
