.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTask_86FAC8__destructor:near
extern _ZN15CTaskSimpleNoneD2Ev:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_5f9b20:byte
public _eh_unwind_5f9b20_0
public _eh_unwind_5f9b20_1
public _eh_handler_5f9b20
.text segment byte public use32 'CODE'
_eh_unwind_5f9b20_0:
lea ecx, [ebp - 030h]
jmp near ptr CTask_86FAC8__destructor
_eh_unwind_5f9b20_1:
lea ecx, [ebp - 038h]
jmp near ptr _ZN15CTaskSimpleNoneD2Ev
_eh_handler_5f9b20:
mov eax, offset _eh_funcinfo_5f9b20
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
