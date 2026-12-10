# ============================================================
#                  TIC-TAC-TOE: BOOGALOO EDITION
# ============================================================
# Author: James Jordon
# Institution: Hocking College
# Course: Python Essentials 1
# Semester: Fall 2026
# Project: NetAcad PE1 Final Project
# Version: 1.0
#
# Description:
# A console-based Tic-Tac-Toe game featuring a human player
# competing against a computer using randomized moves.
#
# Concepts Demonstrated:
# - Functions and parameter passing
# - Nested lists and tuple coordinates
# - Conditional statements and loops
# - Floor division and modulo operations
# - Input validation and exception handling
# - Random number generation
# - Software testing and debugging
#
# Design Philosophy:
# Maintain simplicity, readability, and functionality using
# foundational Python concepts introduced throughout PE1.
# ============================================================
from random import randrange
board = [
    [1, 2, 3],
    [4, "X", 6],
    [7, 8, 9]
]

def display_board(board):
    """Display the current game board in the console."""
    print("+-------+-------+-------+")
    for row in board:
        print("|       |       |       |")
        print("|   ", row[0], "   |   ", row[1],
              "   |   ", row[2], "   |", sep="")
        print("|       |       |       |")
        print("+-------+-------+-------+")


def enter_move(board):
    """Accept and validate the player's move."""
    while True:
        try:
            move = int(input("Enter your move: "))

            if move < 1 or move > 9:
                print("Choose a number between 1 and 9.")
                continue

            row = (move - 1) // 3
            column = (move - 1) % 3

            if board[row][column] in ("X", "O"):
                print("That square is occupied.")
                continue

            board[row][column] = "O"
            break

        except ValueError:
            print("Invalid input. Enter an integer.")

def make_list_of_free_fields(board):
    """Return available squares as coordinate tuples."""
    free_fields = []

    for row in range(3):
        for column in range(3):
            if board[row][column] not in ("X", "O"):
                free_fields.append((row, column))

    return free_fields

def victory_for(board, sign):
    """Check horizontal, vertical, and diagonal victories."""
    
    for i in range(3):

        # Check horizontal rows.
        if board[i][0] == board[i][1] == board[i][2] == sign:
            return True

        # Check vertical columns.
        if board[0][i] == board[1][i] == board[2][i] == sign:
            return True

    # Check both diagonals.
    if board[0][0] == board[1][1] == board[2][2] == sign:
        return True

    if board[0][2] == board[1][1] == board[2][0] == sign:
        return True

    return False

def draw_move(board):
    """Randomly select an available square for the computer."""
    free_fields = make_list_of_free_fields(board)

    if len(free_fields) > 0:
        choice = randrange(len(free_fields))
        row, column = free_fields[choice]
        board[row][column] = "X"


# Main game loop
print("=" * 57)
print("          TIC-TAC-TOE: BOOGALOO EDITION")
print("                  Version 1.0")
print("          Developed by James Taylor Jordon")
print("=" * 57)
print()
print("                     GAME RULES")
print("-" * 57)
print("You are O. The computer is X.")
print("The computer always makes the first move.")
print("Select an available square numbered 1 through 9.")
print("Three matching symbols in a line wins the game.")
print("-" * 57)
print("                  LET THE GAMES BEGIN!")
print("=" * 57)
print()

display_board(board)


while True:

    # Player's turn
    enter_move(board)
    display_board(board)

    if victory_for(board, "O"):
        print("You won!")
        break

    if not make_list_of_free_fields(board):
        print("It's a tie!")
        break

    # Computer's turn
    draw_move(board)
    display_board(board)

    if victory_for(board, "X"):
        print("The computer won!")
        break

    if not make_list_of_free_fields(board):
        print("It's a tie!")
        break

print()
print("=" * 57)
print("                      GAME OVER")
print("-" * 57)
print("        Thank you for playing Boogaloo Edition!")
print("          Developed by James Jordon")
print("                Hocking College | 2026")
print("=" * 57)