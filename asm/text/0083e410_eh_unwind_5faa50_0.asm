.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN15CTaskSimpleNoneD2Ev:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_5faa50:byte
public _eh_unwind_5faa50_0
public _eh_handler_5faa50
.text segment byte public use32 'CODE'
_eh_unwind_5faa50_0:
lea ecx, [ebp - 014h]
jmp near ptr _ZN15CTaskSimpleNoneD2Ev
_eh_handler_5faa50:
mov eax, offset _eh_funcinfo_5faa50
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
