.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??1CTaskSimpleStandStill@@UAE@XZ:near
extern _ZN30CTaskSimpleCarSetPedInAsDriverD2Ev:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_64cf40:byte
public _eh_unwind_64cf40_0
public _eh_unwind_64cf40_1
public _eh_handler_64cf40
.text segment byte public use32 'CODE'
_eh_unwind_64cf40_0:
lea ecx, [ebp - 02Ch]
jmp near ptr ??1CTaskSimpleStandStill@@UAE@XZ
_eh_unwind_64cf40_1:
lea ecx, [ebp - 048h]
jmp near ptr _ZN30CTaskSimpleCarSetPedInAsDriverD2Ev
_eh_handler_64cf40:
mov eax, offset _eh_funcinfo_64cf40
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
