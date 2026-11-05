.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CMatrixD2Ev:near
extern _ZN7CObjectdlEPv:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_737c80:byte
public _eh_unwind_737c80_0
public _eh_unwind_737c80_1
public _eh_unwind_737c80_2
public _eh_unwind_737c80_3
public _eh_unwind_737c80_4
public _eh_handler_737c80
.text segment byte public use32 'CODE'
_eh_unwind_737c80_0:
lea ecx, [ebp - 084h]
jmp near ptr _ZN7CMatrixD2Ev
_eh_unwind_737c80_1:
mov eax, dword ptr [ebp - 0ACh]
push eax
call near ptr _ZN7CObjectdlEPv
pop ecx
ret
_eh_unwind_737c80_2:
mov eax, dword ptr [ebp - 0ACh]
push eax
call near ptr _ZN7CObjectdlEPv
pop ecx
ret
_eh_unwind_737c80_3:
mov eax, dword ptr [ebp - 0ACh]
push eax
call near ptr _ZN7CObjectdlEPv
pop ecx
ret
_eh_unwind_737c80_4:
mov eax, dword ptr [ebp - 0ACh]
push eax
call near ptr _ZN7CObjectdlEPv
pop ecx
ret
_eh_handler_737c80:
mov eax, offset _eh_funcinfo_737c80
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh
.text ends
end
