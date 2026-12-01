let read_input f =
  In_channel.with_open_text f In_channel.input_lines
  |> List.filter (fun line -> String.is_empty line |> not)
  |> List.map int_of_string

module IntMap = Map.Make (Int)

let freqs =
  let f counts id =
    IntMap.update id
      (function None -> Some 1 | Some prev -> Some (prev + 1))
      counts
  in
  List.fold_left f IntMap.empty

let part1 ids =
  freqs ids |> IntMap.to_list
  |> List.sort (fun (_, count1) (_, count2) -> count2 - count1)
  |> List.take 3 |> List.map fst |> List.fold_left ( * ) 1

let part2 ids =
  freqs ids |> IntMap.to_list
  |> List.sort (fun (_, count1) (_, count2) -> count1 - count2)
  |> List.take 3 |> List.map fst |> List.fold_left ( * ) 1

let () =
  "./day_01/input/test.txt" |> read_input |> part1 |> Int.to_string
  |> print_endline;
  "./day_01/input/data.txt" |> read_input |> part1 |> Int.to_string
  |> print_endline;
  "./day_01/input/test.txt" |> read_input |> part2 |> Int.to_string
  |> print_endline;
  "./day_01/input/data.txt" |> read_input |> part2 |> Int.to_string
  |> print_endline
