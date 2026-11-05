.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CSprite2dD2Ev:near
extern ___CxxFrameHandler:near
extern __vector_destructor:near
extern _eh_funcinfo_579440:byte
public _eh_unwind_579440_0
public _eh_handler_579440
.text segment byte public use32 'CODE'
_eh_unwind_579440_0:
push offset _ZN9CSprite2dD2Ev
push 019h
push 4
mov eax, dword ptr [ebp - 010h]
add eax, 0F8h
push eax
call near ptr __vector_destructor
ret
_eh_handler_579440:
mov eax, offset _eh_funcinfo_579440
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
