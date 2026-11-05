.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6List_cD2Ev:near
extern _ZN9IKChain_cD2Ev:near
extern ___CxxFrameHandler:near
extern __vector_destructor:near
extern _eh_funcinfo_618030:byte
public _eh_unwind_618030_0
public _eh_unwind_618030_1
public _eh_handler_618030
.text segment byte public use32 'CODE'
_eh_unwind_618030_0:
push offset _ZN9IKChain_cD2Ev
push 020h
push 058h
mov eax, dword ptr [ebp - 010h]
push eax
call near ptr __vector_destructor
ret
_eh_unwind_618030_1:
mov ecx, dword ptr [ebp - 010h]
add ecx, 0B00h
jmp near ptr _ZN6List_cD2Ev
_eh_handler_618030:
mov eax, offset _eh_funcinfo_618030
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
