.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN19FxInterpInfoFloat_cD2Ev:near
extern _ZN8FxInfo_cD2Ev:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_4a51b0:byte
public _eh_unwind_4a51b0_0
public _eh_unwind_4a51b0_1
public _eh_handler_4a51b0
.text segment byte public use32 'CODE'
_eh_unwind_4a51b0_0:
mov ecx, dword ptr [ebp - 010h]
jmp near ptr _ZN8FxInfo_cD2Ev
_eh_unwind_4a51b0_1:
mov ecx, dword ptr [ebp - 010h]
add ecx, 8
jmp near ptr _ZN19FxInterpInfoFloat_cD2Ev
_eh_handler_4a51b0:
mov eax, offset _eh_funcinfo_4a51b0
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh
.text ends
end
