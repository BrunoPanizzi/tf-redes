import gleam/bit_array
import gleam/erlang/process
import gleam/int
import gleam/io
import gleam/result
import toss

const port = 6000

fn handle_message(conn: toss.Socket) {
  let assert Ok(#(_, _, response)) = toss.receive_forever(conn, 2048)
  use res <- result.try(bit_array.to_string(response))
  io.println("Received message: " <> res)
  handle_message(conn)
}

pub fn start_server() {
  io.println("Starting UDP server on port " <> int.to_string(port) <> "...")
  let assert Ok(socket) =
    toss.new(port)
    |> toss.use_ipv4()
    |> toss.open()

  io.println("Listening...")
  handle_message(socket)
}

pub fn main() {
  io.println("Starting UDP server on port " <> int.to_string(port) <> "...")
  start_server()
}
