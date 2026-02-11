$include (c8051f020.inc) 
cseg
org 0000h
ljmp RESET	;keep code past future ISR to avoid overflow to ISR vector



RESET:	mov wdtcn,#0DEh ; disable watchdog
				mov wdtcn,#0ADh
				mov xbr2,#40h ; enable port output

				;clear led bar
				mov p3, #0FFh
				setb p2.0
				setb p2.1

				;set buttons as input
				setb p2.6
				setb p2.7

				;read switches
				mov a, p1
				anl a, #03h 	;grab just the first 2 bits
				inc a					;start at 1 instead of 0
				mov 30h, a		;store player1 window at 30h (first add. of general ram)

		    ;read again for player2
		    mov a, p1
		    anl a, #0Ch   ;grab bits 2-3
		    rr a          ;push the bits down to 0-1
		    rr a
		    inc a         ;start at 1 instead of 0
		    mov 31h, a   	;store player2 window at 31h	
				
				;player2 window start = 11-value at 31h
		    mov a, #11
		    clr c
		    subb a, 31h
		    mov 32h, a           ;store window start at 32h

				;read for speed control value
				mov a, p1
				anl a, #0F0h	;grab high nibble
				swap a				;make the number start at 0
				mov 33h, a

				;swap direction flag
				cpl 20h.0		;first address of bit add. memory
				jb 20h.0, PASS

				;start right if jump not taken
				mov p3, #0FEh		;set led1
    		mov R4, #1			;ball at position 1
    		ljmp MOVING_LEFT

				;start left if jump is taken
PASS:		clr p2.1			;set led10
    		mov r4, #10		;ball at position 10
    		ljmp MOVING_RIGHT


end