.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN15WaterCreature_cD2Ev:near
extern _ZN6List_cD2Ev:near
extern ___CxxFrameHandler:near
extern __vector_destructor:near
extern _eh_funcinfo_6e3eb0:byte
public _eh_unwind_6e3eb0_0
public _eh_unwind_6e3eb0_1
public _eh_handler_6e3eb0
.text segment byte public use32 'CODE'
_eh_unwind_6e3eb0_0:
push offset _ZN15WaterCreature_cD2Ev
push 080h
push 034h
mov eax, dword ptr [ebp - 010h]
push eax
call near ptr __vector_destructor
ret
_eh_unwind_6e3eb0_1:
mov ecx, dword ptr [ebp - 010h]
add ecx, 01A00h
jmp near ptr _ZN6List_cD2Ev
_eh_handler_6e3eb0:
mov eax, offset _eh_funcinfo_6e3eb0
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh
.text ends
end
