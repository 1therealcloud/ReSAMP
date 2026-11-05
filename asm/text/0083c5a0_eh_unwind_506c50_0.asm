.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ___CxxFrameHandler:near
extern _eh_funcinfo_506c50:byte
extern sub_506c40:near
public _eh_unwind_506c50_0
public _eh_handler_506c50
.text segment byte public use32 'CODE'
_eh_unwind_506c50_0:
mov ecx, dword ptr [ebp - 010h]
jmp near ptr sub_506c40
_eh_handler_506c50:
mov eax, offset _eh_funcinfo_506c50
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
