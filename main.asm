INCLUDE Irvine32.inc

.data 
    Option1Msg BYTE "Push" , 0ah, 0dh , 0
    Option2Msg  BYTE "Pop" , 0ah , 0dh , 0
    Option3Msg BYTE "Peek" , 0ah , 0dh , 0

    initialXCoordinate BYTE 10
    initialYCoordinate BYTE 4 
    boxXLength BYTE 30
    boxYLength BYTE 5

    select BYTE 0


.code   


    DRAWBOX PROC
        push eax 
        push ecx 
        push edx

        ;top 

        mov dl , bl
        mov dh, bh
        call Gotoxy

        movzx ecx , boxXLength

        top:
            mov al , '-'
            call WriteChar 
            loop top
        
        inc dh
        movzx ecx , boxYLength
        side: 
            mov dl , bl
            call Gotoxy

            mov al , '|'
            call WriteChar

            mov dl , bl 
            add dl , boxXLength
            dec dl
            call Gotoxy
            mov al , '|'
            call WriteChar

            inc dh
            loop side
        mov dh , bh
        mov dl , bl;
        add dh , boxYLength
        call Gotoxy 

        movzx ecx , boxXLength

        bottom: 
            mov al , '-'
            call WriteChar
            loop bottom
        


        ; center_row = start_row + (height / 2)
        ; center_col = start_col + (width  / 2)
        
        mov dl , bl 
        mov dh , bh 

        mov al , boxXLength

        shr al , 1

        add dl , al

        mov ah , boxYLength

        shr ah , 1 
        add dh , ah
        
        call Gotoxy

        mov al , '5'
        call WriteChar
        pop edx
        pop eax 
        pop ecx

        ret


    DRAWBOX ENDP


    DRAWMENU PROC
        mov dh , 10
        mov dl , 2

        call Gotoxy

        cmp select , 0 
        je sel1
        mov eax , white + (black * 16)
        jmp option1

        sel1: 
            mov eax , green + (black * 16)
        option1:
            call SetTextColor
            mov edx , OFFSET Option1Msg
            call WriteString

            mov dh , 12
            mov dl , 10
            call Gotoxy

            cmp select , 1 
            je sel2
            mov eax , white + (black * 16 )
            jmp option2
        sel2:
            mov eax , green + (black * 16)
        option2:
            call SetTextColor
            mov edx , OFFSET Option2Msg
            call WriteString

            mov dh , 14
            mov dl , 10
            call Gotoxy

            cmp select , 2 
            je sel3
            mov eax , white + (black * 16 )
            jmp option3
        
        sel3:
            mov eax,  green + (black * 16)
        option3:
            call SetTextColor
            mov edx , OFFSET Option3Msg
            call WriteString

            

    DRAWMENU ENDP
    MAIN PROC

        
        call Clrscr
        ; call DRAWMENU
        mov bl , initialXCoordinate 
        mov bh , initialYCoordinate
        call DRAWBOX
        mov bl , initialXCoordinate
        add bh , boxYLength
        call DRAWBOX 
    MAIN ENDP

END main