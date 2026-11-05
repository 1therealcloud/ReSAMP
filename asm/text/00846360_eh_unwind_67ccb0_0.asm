.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN16CEventSoundQuietD2Ev:near
extern _ZN5CTaskdlEPv:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_67ccb0:byte
public _eh_unwind_67ccb0_0
public _eh_unwind_67ccb0_1
public _eh_unwind_67ccb0_2
public _eh_unwind_67ccb0_3
public _eh_unwind_67ccb0_4
public _eh_unwind_67ccb0_5
public _eh_unwind_67ccb0_6
public _eh_unwind_67ccb0_7
public _eh_unwind_67ccb0_8
public _eh_unwind_67ccb0_9
public _eh_unwind_67ccb0_10
public _eh_handler_67ccb0
.text segment byte public use32 'CODE'
_eh_unwind_67ccb0_0:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_67ccb0_1:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_67ccb0_2:
mov eax, dword ptr [ebp - 074h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_67ccb0_3:
mov eax, dword ptr [ebp - 074h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_67ccb0_4:
lea ecx, [ebp - 064h]
jmp near ptr _ZN16CEventSoundQuietD2Ev
_eh_unwind_67ccb0_5:
mov eax, dword ptr [ebp - 074h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_67ccb0_6:
mov eax, dword ptr [ebp - 074h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_67ccb0_7:
mov eax, dword ptr [ebp - 074h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_67ccb0_8:
mov eax, dword ptr [ebp - 074h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_67ccb0_9:
lea ecx, [ebp - 038h]
jmp near ptr _ZN16CEventSoundQuietD2Ev
_eh_unwind_67ccb0_10:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_handler_67ccb0:
mov eax, offset _eh_funcinfo_67ccb0
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh
.text ends
end
