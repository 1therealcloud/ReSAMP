.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplexGangHasslePed__dtor:near
extern CTask_86F9D4__destructor:near
extern _ZN15CTaskSimpleNoneD2Ev:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_5f9d50:byte
public _eh_unwind_5f9d50_0
public _eh_unwind_5f9d50_1
public _eh_unwind_5f9d50_2
public _eh_unwind_5f9d50_3
public _eh_unwind_5f9d50_4
public _eh_unwind_5f9d50_5
public _eh_handler_5f9d50
.text segment byte public use32 'CODE'
_eh_unwind_5f9d50_0:
lea ecx, [ebp - 07Ch]
jmp near ptr CTask_86F9D4__destructor
_eh_unwind_5f9d50_1:
lea ecx, [ebp - 08Ch]
jmp near ptr _ZN15CTaskSimpleNoneD2Ev
_eh_unwind_5f9d50_2:
lea ecx, [ebp - 07Ch]
jmp near ptr CTaskComplexGangHasslePed__dtor
_eh_unwind_5f9d50_3:
lea ecx, [ebp - 08Ch]
jmp near ptr _ZN15CTaskSimpleNoneD2Ev
_eh_unwind_5f9d50_4:
lea ecx, [ebp - 038h]
jmp near ptr CTaskComplexGangHasslePed__dtor
_eh_unwind_5f9d50_5:
lea ecx, [ebp - 084h]
jmp near ptr _ZN15CTaskSimpleNoneD2Ev
_eh_handler_5f9d50:
mov eax, offset _eh_funcinfo_5f9d50
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
