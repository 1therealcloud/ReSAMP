.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN5CTaskdlEPv:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_4bbcd0:byte
public _eh_unwind_4bbcd0_0
public _eh_unwind_4bbcd0_1
public _eh_unwind_4bbcd0_2
public _eh_handler_4bbcd0
.text segment byte public use32 'CODE'
_eh_unwind_4bbcd0_0:
mov eax, dword ptr [ebp + 0Ch]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_4bbcd0_1:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_4bbcd0_2:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_handler_4bbcd0:
mov eax, offset _eh_funcinfo_4bbcd0
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
