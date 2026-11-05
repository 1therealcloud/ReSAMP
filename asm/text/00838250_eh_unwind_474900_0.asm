.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CEventAttractor__dtor:near
extern _ZN5CTaskdlEPv:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_474900:byte
public _eh_unwind_474900_0
public _eh_unwind_474900_1
public _eh_handler_474900
.text segment byte public use32 'CODE'
_eh_unwind_474900_0:
lea ecx, [ebp - 0B4h]
jmp near ptr CEventAttractor__dtor
_eh_unwind_474900_1:
mov eax, dword ptr [ebp - 0120h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_handler_474900:
mov eax, offset _eh_funcinfo_474900
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
