[org 0x0100]
jmp start

ForDX:dw 0
Left_UpperValue_DX:dw 30
Right_UpperValue_Dx:dw 50
Left_DownValue_DX:dw 30
Right_DownValue_Dx:dw 50
R:dw 23
C:dw 40
X:dw 1
Y:dw 1
printcount:dw 1
CMPLocation:dw 0
oldisr:dd 0
oldkb:dd 0
Player_A_point:dw 0x30
Player_B_point:dw 0x30
MessageA:db 'Player A Win The Game'
MessageB:db 'Player B Win The Game'

clearscreen:
		mov ax, 0xb800 
		mov es, ax 
		mov di, 0 
     nextchar:
		mov word [es:di], 0x0720 
		add di, 2 
		cmp di, 4000 
		jne nextchar 
		ret
screenlocation:
		push bp
		mov bp, sp
		push ax
		xor ax,ax
		mov al, 80 
		mul byte[bp+6] ; multiply with y position(Row)
		add ax, [bp+4] ; add x position (column)
		shl ax, 1 
		mov word[ForDX],ax
		pop ax
		pop bp
		ret 4
printpadalA:
		pusha
		push cs
		pop ds
		push word 0
		push word[Left_UpperValue_DX]
		call screenlocation
		mov di,word[ForDX]
		mov ax,0xb800
		mov es,ax
		mov cx,20
     printingA:
		mov word[es:di],0x7020
		add di,2
		loop printingA
		popa
		ret
printpadalB:
		pusha
		push cs
		pop ds
		push word 24
		push word[Left_DownValue_DX]
		call screenlocation
		mov di,word[ForDX]
		mov cx,20
		mov ax,0xb800
		mov es,ax
     printingB:
        mov word[es:di],0x7020
        add di,2
        loop printingB
		popa
		ret 
PrintAsterik:
		push cs
		pop ds
		xor ax,ax
		mov al, 80 
		mul byte[R] 
		add ax, [C] 
		shl ax, 1 	
		mov di,ax
		mov ax,0xb800 
		mov es,ax
		mov word[es:di],0x072A 
		ret
Asterik:
		pusha
		push cs
		pop ds
        cmp word[printcount],2
	    jne exit11
	    call clearscreen
		mov word[printcount],0	
l1:
    	cmp word[Y], 1
    	jne L3
    	cmp word[X], 1
    	jne L2
    	dec word[R]          
    	inc word[C]          
    	cmp word[C], 79      
    	jne l1case1
    	mov word[CMPLocation],1
    	mov word[X], 0  
    	jmp l1case1
exit11:  
        jmp Exit
     L3:
        jmp l3
     L2:
        jmp l2
l1case1:
       cmp word[R], -1      
       je l1case2           
       cmp word[R], 0     
       jne exit1
   	   xor ax,ax
		xor bx,bx
		mov ax,word[Left_UpperValue_DX]
		mov bx,word[Right_UpperValue_Dx]
		cmp word[C],bx
		jg exit1
		cmp word[C],ax
		jl exit1
    	add word[R], 2       
    	mov word[Y], 0          
        jmp Exit
below1:
        cmp word[CMPLocation],1
        jne exit1
        mov word[X],1
        jmp Exit
l1case2:
    	inc word[Player_B_point]
    	mov word[Left_UpperValue_DX],30
        mov word[Right_UpperValue_Dx],50
        mov word[Left_DownValue_DX],30
		mov word[Right_DownValue_Dx],50
		xor ax, ax
    	mov ax, word[Left_DownValue_DX]
    	add ax, word[Right_DownValue_Dx]
    	shr ax, 1
    	mov word[R], 23      
    	mov word[C], ax      
    	jmp Exit
 
 	    exit1:
  	   jmp Exit
l2:
		dec word[R]
		dec word[C]
		cmp word[C],0
		jne l2case1
		mov word[CMPLocation],1
		mov word[X],1
l2case1:
		cmp word[R],-1
		je l2case2
		cmp word[R],0
		jne exit2
		xor ax,ax
		xor bx,bx
		mov ax,word[Left_UpperValue_DX]
		mov bx,word[Right_UpperValue_Dx]
		cmp word[C],bx
 		jg below2
		sub ax,2
		cmp word[C],ax
		jl below2
		add word[R],2
		mov word[Y],0
		jmp Exit
below2:
		cmp word[CMPLocation],1
		jne exit2
		mov word[X],0
		jmp Exit
l2case2:
		inc word[Player_B_point]
		mov word[Left_UpperValue_DX],30
        mov word[Right_UpperValue_Dx],50
        mov word[Left_DownValue_DX],30
		mov word[Right_DownValue_Dx],50
		xor ax,ax
		mov ax,word[Left_DownValue_DX]
		add ax,word[Right_DownValue_Dx]
		shr ax,1
		mov word[R],23
		mov word[C],ax
      exit2:
		jmp Exit
l3:
		cmp word[X],0
		je l3next
		jmp l4
l3next:
		inc word[R]
		dec word[C]
		cmp word[C],0
		jne l3case1
		mov word[CMPLocation],1
		mov word[X],1
l3case1:
		cmp word[R],25
		je l3case2
		cmp word[R],24
		jne exit3
		xor ax,ax
		xor bx,bx
		mov ax,word[Left_DownValue_DX]
		mov bx,word[Right_DownValue_Dx]
		cmp word[C],bx
		jg below3
		sub ax,2
		cmp word[C],ax
		jl below3
		sub word[R],2
		mov word[Y],1
		jmp Exit
below3:
		cmp word[CMPLocation],1
		jne exit3
		mov word[X],0
		jmp Exit
l3case2:
		inc word[Player_A_point]
		mov word[Left_UpperValue_DX],30
        mov word[Right_UpperValue_Dx],50
        mov word[Left_DownValue_DX],30
		mov word[Right_DownValue_Dx],50
		xor ax,ax
		mov ax,word[Left_UpperValue_DX]
		add ax,word[Right_UpperValue_Dx]
		shr ax,1
		mov word[R],1
		mov word[C],ax
      exit3:
		jmp Exit
l4:
		inc word[R]
		inc word[C]
		cmp word[C],79
		jne l4case1
		mov word[CMPLocation],1
		mov word[X],0
l4case1:
		cmp word[R],25
		je l4case2
		cmp word[R],24
		jne Exit
		xor ax,ax
		xor bx,bx
		mov ax,word[Left_DownValue_DX]
		mov bx,word[Right_DownValue_Dx]
		cmp word[C],bx
		jg below4
		cmp word[C],ax
		jl below4
		sub word[R],2
		mov word[Y],1
		jmp Exit
below4:
		cmp word[CMPLocation],1
		jne Exit
		mov word[X],1
		jmp Exit
l4case2:
		inc word[Player_A_point]
		mov word[Left_UpperValue_DX],30
        mov word[Right_UpperValue_Dx],50
        mov word[Left_DownValue_DX],30
		mov word[Right_DownValue_Dx],50
		xor ax,ax
		mov ax,word[Left_UpperValue_DX]
		add ax,word[Right_UpperValue_Dx]
		shr ax,1
		mov word[R],1
		mov word[C],ax
Exit:
		inc word[printcount]
		mov word[CMPLocation],0
		call PrintAsterik
		call printpadalA
		call printpadalB
		call A_AND_B_Points
		mov al, 0x20
		out 0x20, al 
		popa
		iret 
A_AND_B_Points:
		push word 0xb800
		pop es
		push cs
		pop ds
		mov ax,0x41
		mov ah,0x04
		mov word[es:320],ax
		mov ax,word[Player_A_point]
		mov ah,0x04
		mov word[es:324],ax
		mov ax,0x42
		mov ah,0x01
		mov word[es:3680],ax
		mov ax,word[Player_B_point]
		mov ah,0x01
		mov word[es:3684],ax
		ret
kbisr: 
		pusha
		push cs
		pop ds
		push word 0xb800
		pop es
		xor ax,ax
		in al,0x60
		cmp word[Y],1
		jne PaddleB
UpperLeftMove:
		cmp al,0x4B
		jne UpperRightMove
		cmp word[Left_UpperValue_DX],0
		je End1
		dec word [Left_UpperValue_DX]
		dec word [Right_UpperValue_Dx]
		jmp End1

UpperRightMove:
		cmp al,0x4D
		jne End1
		cmp word[Right_UpperValue_Dx],80
		je End1
		inc word [Right_UpperValue_Dx]
		inc word [Left_UpperValue_DX]
		End1:
		jmp End
PaddleB:
		cmp al,0x4B
		jne DownRightMove
		DownLeftMove:
		cmp word[Left_DownValue_DX],0
		je End2
		dec word [Left_DownValue_DX]
		dec word [Right_DownValue_Dx]
      End2:
		jmp End
DownRightMove:
		cmp al,0x4D
		jne End1
		cmp word[Right_DownValue_Dx],80
		je End1
		inc word [Right_DownValue_Dx]
		inc word [Left_DownValue_DX]
End:
		popa
		mov al,0x20
		out 0x20,al
		iret
printstring:
		push bp
		mov bp,sp
		push cs
		pop ds
		mov ax,0xb800
		mov es,ax
		mov si,[bp+4]
		mov cx,21
		mov ah,0x74
		mov di,1980
		cld
    printnext:		
		lodsb
		stosw
		loop printnext
		pop bp
		ret 2
start:
	  call clearscreen
	  call printpadalA
	  call printpadalB
	  call A_AND_B_Points
		xor ax,ax
		mov es,ax
		mov ax,[es:8*4]
		mov [oldisr],ax
		mov ax,[es:8*4 + 2]
		mov [oldisr+2],ax
		mov ax,[es:9*4]
		mov [oldkb],ax
		mov ax,[es:9*4+2]
		mov [oldkb+2],ax
		mov word[Player_A_point], 0x30
		xor ax, ax
		mov es, ax 
		cli 
		mov word [es:8*4], Asterik 
		mov [es:8*4+2], cs 
		mov word [es:9*4],kbisr
		mov [es:9*4+2],cs
		sti 
Terminate:
		cmp word[Player_A_point],0x35
		jne nextcheck
		mov ax,MessageA
		push ax
		call clearscreen
	    call printstring
		jmp Finalterminate
        nextcheck:
        cmp word[Player_B_point],0x35
		jne Terminate
		mov ax,MessageB
		push ax
		call clearscreen
	    call printstring
Finalterminate:
		xor ax,ax
		mov es,ax
		mov ax,[oldisr]
		mov [es:8*4],ax
		mov ax,[oldisr+2]
		mov [es:8*4+2],ax
		mov ax,[oldkb]
		mov [es:9*4],ax
		mov ax,[oldkb+2]
		mov [es:9*4+2],ax
		mov ax,0x4c00
		int 0x21
