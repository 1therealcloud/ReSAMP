.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleD2Ev:near
extern _ZN5CTaskdlEPv:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_646d70:byte
public _eh_unwind_646d70_0
public _eh_unwind_646d70_1
public _eh_unwind_646d70_2
public _eh_handler_646d70
.text segment byte public use32 'CODE'
_eh_unwind_646d70_0:
mov ecx, dword ptr [ebp - 014h]
jmp near ptr _ZN11CTaskSimpleD2Ev
_eh_unwind_646d70_1:
mov eax, dword ptr [ebp - 010h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_646d70_2:
mov eax, dword ptr [ebp + 0Ch]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_handler_646d70:
mov eax, offset _eh_funcinfo_646d70
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
