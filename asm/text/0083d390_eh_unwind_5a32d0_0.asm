.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CMatrixD2Ev:near
extern _ZN7CObjectdlEPv:near
extern _ZN9CBuildingdlEPv:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_5a32d0:byte
public _eh_unwind_5a32d0_0
public _eh_unwind_5a32d0_1
public _eh_unwind_5a32d0_2
public _eh_unwind_5a32d0_3
public _eh_handler_5a32d0
.text segment byte public use32 'CODE'
_eh_unwind_5a32d0_0:
mov eax, dword ptr [ebp - 0E4h]
push eax
call near ptr _ZN7CObjectdlEPv
pop ecx
ret
_eh_unwind_5a32d0_1:
mov eax, dword ptr [ebp - 0E4h]
push eax
call near ptr _ZN9CBuildingdlEPv
pop ecx
ret
_eh_unwind_5a32d0_2:
lea ecx, [ebp - 0A8h]
jmp near ptr _ZN7CMatrixD2Ev
_eh_unwind_5a32d0_3:
lea ecx, [ebp - 054h]
jmp near ptr _ZN7CMatrixD2Ev
_eh_handler_5a32d0:
mov eax, offset _eh_funcinfo_5a32d0
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
