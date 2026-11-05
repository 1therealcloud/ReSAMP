.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10BoneNode_cD2Ev:near
extern ___CxxFrameHandler:near
extern __vector_destructor:near
extern _eh_funcinfo_617390:byte
public _eh_unwind_617390_0
public _eh_handler_617390
.text segment byte public use32 'CODE'
_eh_unwind_617390_0:
push offset _ZN10BoneNode_cD2Ev
push 080h
push 098h
mov eax, dword ptr [ebp - 010h]
push eax
call near ptr __vector_destructor
ret
_eh_handler_617390:
mov eax, offset _eh_funcinfo_617390
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
