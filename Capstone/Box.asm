
// ============================================
// Nand2Tetris Capstone - Box.asm
// Personal Number K = 88
// Width  = 16 pixels
// Height = 20 rows
// Starting Row = 88
// ============================================

// Continuously check keyboard
(LOOP)
    @KBD
    D=M

    @DRAW_BLACK
    D;JNE

    @DRAW_WHITE
    0;JMP


// Set drawing color to black
(DRAW_BLACK)
    @color
    M=-1

    @START_DRAW
    0;JMP


// Set drawing color to white
(DRAW_WHITE)
    @color
    M=0


// Initialize drawing variables
(START_DRAW)

    // SCREEN + (32 * 88) = 19200
    @19200
    D=A
    @addr
    M=D

    // Initialize height counter = 20
    @20
    D=A
    @rows
    M=D


// Draw 20 rows
(ROW_LOOP)

    // Check if all rows are completed
    @rows
    D=M

    @LOOP
    D;JEQ

    // Write black or white to screen
    @color
    D=M

    @addr
    A=M
    M=D

    // Move to next screen row
    // Each row contains 32 words
    @32
    D=A

    @addr
    M=D+M

    // Decrease row counter
    @rows
    M=M-1

    // Repeat
    @ROW_LOOP
    0;JMP
