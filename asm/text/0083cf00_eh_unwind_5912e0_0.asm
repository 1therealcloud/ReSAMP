.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ___CxxFrameHandler:near
extern __vector_destructor:near
extern _eh_funcinfo_5912e0:byte
extern j_nullsub_19_1:near
extern j_nullsub_81:near
public _eh_unwind_5912e0_0
public _eh_unwind_5912e0_1
public _eh_handler_5912e0
.text segment byte public use32 'CODE'
_eh_unwind_5912e0_0:
push offset j_nullsub_81
push 9
push 0Ch
mov eax, dword ptr [ebp - 010h]
push eax
call near ptr __vector_destructor
ret
_eh_unwind_5912e0_1:
push offset j_nullsub_19_1
push 0200h
push 010h
mov eax, dword ptr [ebp - 010h]
add eax, 06Ch
push eax
call near ptr __vector_destructor
ret
_eh_handler_5912e0:
mov eax, offset _eh_funcinfo_5912e0
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
