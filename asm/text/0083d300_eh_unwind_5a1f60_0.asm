.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CObjectdlEPv:near
extern _ZN9CPhysicalD2Ev:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_5a1f60:byte
public _eh_unwind_5a1f60_0
public _eh_unwind_5a1f60_1
public _eh_unwind_5a1f60_2
public _eh_unwind_5a1f60_3
public _eh_handler_5a1f60
.text segment byte public use32 'CODE'
_eh_unwind_5a1f60_0:
mov eax, dword ptr [ebp - 010h]
push eax
call near ptr _ZN7CObjectdlEPv
pop ecx
ret
_eh_unwind_5a1f60_1:
mov ecx, dword ptr [ebp - 010h]
jmp near ptr _ZN9CPhysicalD2Ev
_eh_unwind_5a1f60_2:
mov eax, dword ptr [ebp - 010h]
push eax
call near ptr _ZN7CObjectdlEPv
pop ecx
ret
_eh_unwind_5a1f60_3:
mov ecx, dword ptr [ebp - 010h]
jmp near ptr _ZN9CPhysicalD2Ev
_eh_handler_5a1f60:
mov eax, offset _eh_funcinfo_5a1f60
jmp near ptr ___CxxFrameHandler
.text ends
end
