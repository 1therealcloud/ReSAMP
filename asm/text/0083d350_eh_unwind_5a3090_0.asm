.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17ProcSurfaceInfo_cD2Ev:near
extern ___CxxFrameHandler:near
extern __vector_destructor:near
extern _eh_funcinfo_5a3090:byte
extern destructor:near
public _eh_unwind_5a3090_0
public _eh_unwind_5a3090_1
public _eh_handler_5a3090
.text segment byte public use32 'CODE'
_eh_unwind_5a3090_0:
push offset _ZN17ProcSurfaceInfo_cD2Ev
push 080h
push 048h
mov eax, dword ptr [ebp - 010h]
add eax, 8
push eax
call near ptr __vector_destructor
ret
_eh_unwind_5a3090_1:
push offset destructor
push 0200h
push 014h
mov eax, dword ptr [ebp - 010h]
add eax, 02408h
push eax
call near ptr __vector_destructor
ret
_eh_handler_5a3090:
mov eax, offset _eh_funcinfo_5a3090
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh
.text ends
end
