.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CAESoundD2Ev:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_4f9710:byte
public _eh_unwind_4f9710_0
public _eh_handler_4f9710
.text segment byte public use32 'CODE'
_eh_unwind_4f9710_0:
lea ecx, [ebp - 080h]
jmp near ptr _ZN8CAESoundD2Ev
_eh_handler_4f9710:
mov eax, offset _eh_funcinfo_4f9710
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
