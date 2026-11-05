.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CMatrixD2Ev:near
extern _ZN7CObjectdlEPv:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_5934e0:byte
public _eh_unwind_5934e0_0
public _eh_unwind_5934e0_1
public _eh_unwind_5934e0_2
public _eh_unwind_5934e0_3
public _eh_unwind_5934e0_4
public _eh_handler_5934e0
.text segment byte public use32 'CODE'
_eh_unwind_5934e0_0:
lea ecx, [ebp - 09Ch]
jmp near ptr _ZN7CMatrixD2Ev
_eh_unwind_5934e0_1:
lea ecx, [ebp - 012Ch]
jmp near ptr _ZN7CMatrixD2Ev
_eh_unwind_5934e0_2:
lea ecx, [ebp - 0E4h]
jmp near ptr _ZN7CMatrixD2Ev
_eh_unwind_5934e0_3:
lea ecx, [ebp - 054h]
jmp near ptr _ZN7CMatrixD2Ev
_eh_unwind_5934e0_4:
mov eax, dword ptr [ebp - 0148h]
push eax
call near ptr _ZN7CObjectdlEPv
pop ecx
ret
_eh_handler_5934e0:
mov eax, offset _eh_funcinfo_5934e0
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
