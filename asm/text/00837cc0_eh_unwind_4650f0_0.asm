.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN19CDecisionMakerTypesD2Ev:near
extern ___CxxFrameHandler:near
extern __vector_destructor:near
extern _eh_funcinfo_4650f0:byte
public _eh_unwind_4650f0_0
public _eh_handler_4650f0
.text segment byte public use32 'CODE'
_eh_unwind_4650f0_0:
push offset _ZN19CDecisionMakerTypesD2Ev
push 014h
push 099Ch
mov eax, dword ptr [ebp - 010h]
add eax, 4
push eax
call near ptr __vector_destructor
ret
_eh_handler_4650f0:
mov eax, offset _eh_funcinfo_4650f0
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
