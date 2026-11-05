.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8FxInfo_cD2Ev:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_4a75e0:byte
public _eh_unwind_4a75e0_0
public _eh_handler_4a75e0
.text segment byte public use32 'CODE'
_eh_unwind_4a75e0_0:
mov ecx, dword ptr [ebp - 010h]
jmp near ptr _ZN8FxInfo_cD2Ev
_eh_handler_4a75e0:
mov eax, offset _eh_funcinfo_4a75e0
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
