.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTask_8706CC__destructor:near
extern _ZN15CTaskSimpleNoneD2Ev:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_5fa910:byte
public _eh_unwind_5fa910_0
public _eh_unwind_5fa910_1
public _eh_handler_5fa910
.text segment byte public use32 'CODE'
_eh_unwind_5fa910_0:
lea ecx, [ebp - 02Ch]
jmp near ptr CTask_8706CC__destructor
_eh_unwind_5fa910_1:
lea ecx, [ebp - 034h]
jmp near ptr _ZN15CTaskSimpleNoneD2Ev
_eh_handler_5fa910:
mov eax, offset _eh_funcinfo_5fa910
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
