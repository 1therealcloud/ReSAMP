.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdlPv:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_5da020:byte
public _eh_unwind_5da020_0
public _eh_unwind_5da020_1
public _eh_unwind_5da020_2
public _eh_handler_5da020
.text segment byte public use32 'CODE'
_eh_unwind_5da020_0:
mov eax, dword ptr [ebp - 010h]
push eax
call near ptr _ZdlPv
pop ecx
ret
_eh_unwind_5da020_1:
mov eax, dword ptr [ebp - 010h]
push eax
call near ptr _ZdlPv
pop ecx
ret
_eh_unwind_5da020_2:
mov eax, dword ptr [ebp - 010h]
push eax
call near ptr _ZdlPv
pop ecx
ret
_eh_handler_5da020:
mov eax, offset _eh_funcinfo_5da020
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
