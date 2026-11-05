.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ___CxxFrameHandler:near
extern _eh_funcinfo_4e6e00:byte
extern sub_447000:near
public _eh_unwind_4e6e00_0
public _eh_handler_4e6e00
.text segment byte public use32 'CODE'
_eh_unwind_4e6e00_0:
mov ecx, dword ptr [ebp - 010h]
jmp near ptr sub_447000
_eh_handler_4e6e00:
mov eax, offset _eh_funcinfo_4e6e00
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
