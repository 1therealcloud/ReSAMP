.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CMatrixD2Ev:near
extern _ZN9CBuildingdlEPv:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_592aa0:byte
public _eh_unwind_592aa0_0
public _eh_unwind_592aa0_1
public _eh_unwind_592aa0_2
public _eh_unwind_592aa0_3
public _eh_unwind_592aa0_4
public _eh_unwind_592aa0_5
public _eh_unwind_592aa0_6
public _eh_unwind_592aa0_7
public _eh_unwind_592aa0_8
public _eh_unwind_592aa0_9
public _eh_unwind_592aa0_10
public _eh_unwind_592aa0_11
public _eh_handler_592aa0
.text segment byte public use32 'CODE'
_eh_unwind_592aa0_0:
lea ecx, [ebp - 024Ch]
jmp near ptr _ZN7CMatrixD2Ev
_eh_unwind_592aa0_1:
lea ecx, [ebp - 0174h]
jmp near ptr _ZN7CMatrixD2Ev
_eh_unwind_592aa0_2:
lea ecx, [ebp - 012Ch]
jmp near ptr _ZN7CMatrixD2Ev
_eh_unwind_592aa0_3:
lea ecx, [ebp - 01BCh]
jmp near ptr _ZN7CMatrixD2Ev
_eh_unwind_592aa0_4:
lea ecx, [ebp - 054h]
jmp near ptr _ZN7CMatrixD2Ev
_eh_unwind_592aa0_5:
lea ecx, [ebp - 09Ch]
jmp near ptr _ZN7CMatrixD2Ev
_eh_unwind_592aa0_6:
lea ecx, [ebp - 0E4h]
jmp near ptr _ZN7CMatrixD2Ev
_eh_unwind_592aa0_7:
lea ecx, [ebp - 0294h]
jmp near ptr _ZN7CMatrixD2Ev
_eh_unwind_592aa0_8:
lea ecx, [ebp - 0204h]
jmp near ptr _ZN7CMatrixD2Ev
_eh_unwind_592aa0_9:
lea ecx, [ebp - 09Ch]
jmp near ptr _ZN7CMatrixD2Ev
_eh_unwind_592aa0_10:
lea ecx, [ebp - 054h]
jmp near ptr _ZN7CMatrixD2Ev
_eh_unwind_592aa0_11:
mov eax, dword ptr [ebp - 02B0h]
push eax
call near ptr _ZN9CBuildingdlEPv
pop ecx
ret
_eh_handler_592aa0:
mov eax, offset _eh_funcinfo_592aa0
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
