.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CMatrixD2Ev:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_71e5d0:byte
public _eh_unwind_71e5d0_0
public _eh_unwind_71e5d0_1
public _eh_unwind_71e5d0_2
public _eh_unwind_71e5d0_3
public _eh_unwind_71e5d0_4
public _eh_unwind_71e5d0_5
public _eh_handler_71e5d0
.text segment byte public use32 'CODE'
_eh_unwind_71e5d0_0:
lea ecx, [ebp - 0E4h]
jmp near ptr _ZN7CMatrixD2Ev
_eh_unwind_71e5d0_1:
lea ecx, [ebp - 09Ch]
jmp near ptr _ZN7CMatrixD2Ev
_eh_unwind_71e5d0_2:
lea ecx, [ebp - 012Ch]
jmp near ptr _ZN7CMatrixD2Ev
_eh_unwind_71e5d0_3:
lea ecx, [ebp - 01BCh]
jmp near ptr _ZN7CMatrixD2Ev
_eh_unwind_71e5d0_4:
lea ecx, [ebp - 054h]
jmp near ptr _ZN7CMatrixD2Ev
_eh_unwind_71e5d0_5:
lea ecx, [ebp - 0174h]
jmp near ptr _ZN7CMatrixD2Ev
_eh_handler_71e5d0:
mov eax, offset _eh_funcinfo_71e5d0
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
