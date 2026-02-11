\# Microcontroller Ping Pong

Two-player real-time reaction game implemented in 8051 assembly for the Silicon Labs C8051F020 microcontroller.



This project simulates a classic “pong”-style game using a 10-LED bar graph to display the ball position and two push buttons as player controls. Each player must press their button at the precise moment the ball reaches their side to return it. Missed timing results in a point for the opponent.



Designed as an embedded systems project emphasizing low-level hardware control, timing, and interrupt-driven input handling.



---



\## Features

\- 2-player competitive gameplay

\- LED bar graph used as moving ball display

\- Push-button paddle controls

\- Real-time timing and reaction mechanics

\- Pure 8051 assembly (no libraries)

\- Modular subroutine-based design

\- Fully documented and commented code



---



\## Hardware

\- Silicon Labs C8051F020 development board

\- 10-LED bar graph

\- 2 push buttons

\- Port-based digital I/O



---



\## How It Works

1\. A “ball” (single lit LED) moves across the bar graph.

2\. When the ball reaches a player's side, they must press their button.

3\. Correct timing returns the ball to the opponent.

4\. Missing the timing awards the opponent a point.

5\. Gameplay continues indefinitely.



The system uses:

\- Port I/O for LEDs and buttons

\- Timer-based delays for ball speed control

\- Polling or interrupts for button detection

\- Assembly subroutines for modular game logic



---





\## Build

Assemble using:

\- Keil µVision

\- Silicon Labs IDE

\- or compatible 8051 assembler



Flash the generated binary to the C8051F020 board.



---



\## Learning Objectives

This project demonstrates:

\- Bare-metal embedded programming

\- Memory-mapped I/O

\- Real-time timing control

\- Interrupt or polling input handling

\- Modular assembly design

\- Hardware/software integration



---



\## Demo

\*(Add a short video here later )\*



---



\## Authors

Brandon Arbegast  

Computer Engineering Student



Zander Kemp

Biomedical Engineering Student



