.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CDummydlEPv:near
extern _ZN9CBuildingdlEPv:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_538090:byte
public _eh_unwind_538090_0
public _eh_unwind_538090_1
public _eh_unwind_538090_2
public _eh_handler_538090
.text segment byte public use32 'CODE'
_eh_unwind_538090_0:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN6CDummydlEPv
pop ecx
ret
_eh_unwind_538090_1:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN9CBuildingdlEPv
pop ecx
ret
_eh_unwind_538090_2:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN9CBuildingdlEPv
pop ecx
ret
_eh_handler_538090:
mov eax, offset _eh_funcinfo_538090
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
