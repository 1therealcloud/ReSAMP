.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ___CxxFrameHandler:near
extern _eh_funcinfo_509230:byte
extern _sub_509140:near
public _eh_unwind_509230_0
public _eh_handler_509230
.text segment byte public use32 'CODE'
_eh_unwind_509230_0:
lea ecx, [ebp - 058h]
jmp near ptr _sub_509140
_eh_handler_509230:
mov eax, offset _eh_funcinfo_509230
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
