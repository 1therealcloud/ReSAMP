.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _CEvent_86F8B8__destructor:near
extern _ZN5CTaskdlEPv:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_662370:byte
public _eh_unwind_662370_1
public _eh_unwind_662370_2
public _eh_unwind_662370_3
public _eh_unwind_662370_4
public _eh_unwind_662370_5
public _eh_handler_662370
.text segment byte public use32 'CODE'
_eh_unwind_662370_1:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_662370_2:
lea ecx, [ebp - 020h]
jmp near ptr _CEvent_86F8B8__destructor
_eh_unwind_662370_3:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_662370_4:
mov eax, dword ptr [ebp - 030h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_662370_5:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_handler_662370:
mov eax, offset _eh_funcinfo_662370
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh
.text ends
end
