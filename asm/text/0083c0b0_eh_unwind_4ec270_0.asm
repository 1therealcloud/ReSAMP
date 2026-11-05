.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CAESoundD2Ev:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_4ec270:byte
public _eh_unwind_4ec270_0
public _eh_handler_4ec270
.text segment byte public use32 'CODE'
_eh_unwind_4ec270_0:
lea ecx, [ebp - 080h]
jmp near ptr _ZN8CAESoundD2Ev
_eh_handler_4ec270:
mov eax, offset _eh_funcinfo_4ec270
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
