.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplexGangHasslePed__dtor:near
extern _ZN15CTaskSimpleNoneD2Ev:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_5fa020:byte
public _eh_unwind_5fa020_0
public _eh_unwind_5fa020_1
public _eh_handler_5fa020
.text segment byte public use32 'CODE'
_eh_unwind_5fa020_0:
lea ecx, [ebp - 038h]
jmp near ptr CTaskComplexGangHasslePed__dtor
_eh_unwind_5fa020_1:
lea ecx, [ebp - 040h]
jmp near ptr _ZN15CTaskSimpleNoneD2Ev
_eh_handler_5fa020:
mov eax, offset _eh_funcinfo_5fa020
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
