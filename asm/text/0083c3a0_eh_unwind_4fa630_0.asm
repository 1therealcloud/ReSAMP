.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CAESoundD2Ev:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_4fa630:byte
public _eh_unwind_4fa630_0
public _eh_handler_4fa630
.text segment byte public use32 'CODE'
_eh_unwind_4fa630_0:
lea ecx, [ebp - 080h]
jmp near ptr _ZN8CAESoundD2Ev
_eh_handler_4fa630:
mov eax, offset _eh_funcinfo_4fa630
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
