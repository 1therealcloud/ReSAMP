.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN15CEventAreaCodesD2Ev:near
extern _ZN5CTaskdlEPv:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_626260:byte
public _eh_unwind_626260_4
public _eh_unwind_626260_23
public _eh_unwind_626260_24
public _eh_handler_626260
.text segment byte public use32 'CODE'
_eh_unwind_626260_4:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_626260_23:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_626260_24:
lea ecx, [ebp - 01Ch]
jmp near ptr _ZN15CEventAreaCodesD2Ev
_eh_handler_626260:
mov eax, offset _eh_funcinfo_626260
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
