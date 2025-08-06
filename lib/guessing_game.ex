defmodule GuessingGame do
  use Application

  def start(_type, _args) do
    main()
    Supervisor.start_link([], strategy: :one_for_one)
  end

  def main do
    correct = :rand.uniform(11) -1
    IO.puts(correct)


    guess =
      IO.gets("Guess a number between 0 and 10: ")
      |> String.trim()


    if String.to_integer(guess) == correct do
      IO.puts("You win!")
    else
      IO.puts("You lose!")
    end
  end
end
