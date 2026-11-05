.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10ListItem_cD2Ev:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_616b80:byte
public _eh_unwind_616b80_0
public _eh_handler_616b80
.text segment byte public use32 'CODE'
_eh_unwind_616b80_0:
mov ecx, dword ptr [ebp - 010h]
jmp near ptr _ZN10ListItem_cD2Ev
_eh_handler_616b80:
mov eax, offset _eh_funcinfo_616b80
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
