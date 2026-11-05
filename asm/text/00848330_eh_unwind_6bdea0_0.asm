.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CMatrixD2Ev:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_6bdea0:byte
extern unk_c1c800:byte
public _eh_unwind_6bdea0_0
public _eh_unwind_6bdea0_1
public _eh_handler_6bdea0
.text segment byte public use32 'CODE'
_eh_unwind_6bdea0_0:
mov eax, dword ptr ds:[unk_c1c800]
and eax, 0FFFFFFFEh
mov dword ptr ds:[unk_c1c800], eax
ret
_eh_unwind_6bdea0_1:
lea ecx, [ebp - 060h]
jmp near ptr _ZN7CMatrixD2Ev
_eh_handler_6bdea0:
mov eax, offset _eh_funcinfo_6bdea0
jmp near ptr ___CxxFrameHandler
.text ends
end
