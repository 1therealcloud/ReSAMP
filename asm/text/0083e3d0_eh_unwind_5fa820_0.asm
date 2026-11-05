.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _CTask_86FA8C__destructor:near
extern _ZN15CTaskSimpleNoneD2Ev:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_5fa820:byte
public _eh_unwind_5fa820_0
public _eh_unwind_5fa820_1
public _eh_handler_5fa820
.text segment byte public use32 'CODE'
_eh_unwind_5fa820_0:
lea ecx, [ebp - 028h]
jmp near ptr _CTask_86FA8C__destructor
_eh_unwind_5fa820_1:
lea ecx, [ebp - 030h]
jmp near ptr _ZN15CTaskSimpleNoneD2Ev
_eh_handler_5fa820:
mov eax, offset _eh_funcinfo_5fa820
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
