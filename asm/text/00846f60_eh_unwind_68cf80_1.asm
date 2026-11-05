.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN5CTaskdlEPv:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_68cf80:byte
public _eh_unwind_68cf80_1
public _eh_unwind_68cf80_2
public _eh_unwind_68cf80_3
public _eh_unwind_68cf80_7
public _eh_unwind_68cf80_5
public _eh_unwind_68cf80_6
public _eh_unwind_68cf80_0
public _eh_unwind_68cf80_4
public _eh_handler_68cf80
.text segment byte public use32 'CODE'
_eh_unwind_68cf80_1:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_68cf80_2:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_68cf80_3:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_68cf80_7:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_68cf80_5:
mov eax, dword ptr [ebp + 8]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_68cf80_6:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_68cf80_0:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_68cf80_4:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_handler_68cf80:
mov eax, offset _eh_funcinfo_68cf80
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
