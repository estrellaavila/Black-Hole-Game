# Black Hole Game

A turn-based, human-versus-computer console game implemented in MIPS Assembly for the MARS simulator. Originally developed as a CS 2340 term project at The University of Texas at Dallas.

## Features

- Triangular game board with 21 positions and six rows, rendered using nested loops.
- Alternating human and randomized computer moves.
- Input validation for out-of-range and occupied positions.
- Signed integer representation of player and computer moves.
- Adjacency-based scoring with a lookup table for all 21 positions.
- Modular procedures with stack and register preservation.

## Getting Started

### Requirements

- MARS MIPS simulator and a compatible Java runtime.
- All eight assembly files in the same directory.

### Running the game

1. Open `main.asm` in MARS.
2. In Settings, enable **Assemble all files in directory** and **Initialize Program Counter to global 'main' if defined**. Keep delayed branching disabled.
3. Assemble the program, then select Run/Go.
4. Enter your moves in the Run I/O console.

## Gameplay

Each participant places the numbers 1 through 10 in alternating turns. Enter an available position from 1 to 21. Positive values represent the human player and negative values represent the computer. The computer randomly selects an open position. After 20 moves, the remaining empty position becomes the black hole. Each participant's score is the sum of the magnitudes of their own neighboring values. Under the intended rules, the lower score wins; equal scores produce a tie.

## Project Structure

| File | Purpose |
| --- | --- |
| `main.asm` | Entry point and game loop |
| `board.asm` | Board storage, initialization and move placement |
| `drawboard.asm` | Triangular console board rendering |
| `input.asm` | Player input and position validation |
| `computer.asm` | Randomized computer moves |
| `score.asm` | Black hole detection, adjacency lookup and scoring |
| `messages.asm` | Instructions and feedback messages |
| `SysCalls.asm` | System call definitions (included by other modules; credited to John Cole) |

## Known Limitations

- The original winner-selection branches in `score.asm` are reversed relative to the stated lowest-score-wins rule. The scores are calculated separately, but the winner label needs correction.
- The computer chooses random available positions rather than using a strategic search algorithm.

## Author

Estrella Avila
