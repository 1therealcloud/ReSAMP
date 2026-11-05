.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _CEvent_85B2E0__destructor:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_6b7280:byte
public _eh_unwind_6b7280_0
public _eh_unwind_6b7280_1
public _eh_unwind_6b7280_2
public _eh_unwind_6b7280_3
public _eh_handler_6b7280
.text segment byte public use32 'CODE'
_eh_unwind_6b7280_0:
lea ecx, [ebp - 084h]
jmp near ptr _CEvent_85B2E0__destructor
_eh_unwind_6b7280_1:
lea ecx, [ebp - 0C0h]
jmp near ptr _CEvent_85B2E0__destructor
_eh_unwind_6b7280_2:
lea ecx, [ebp - 048h]
jmp near ptr _CEvent_85B2E0__destructor
_eh_unwind_6b7280_3:
lea ecx, [ebp - 0C0h]
jmp near ptr _CEvent_85B2E0__destructor
_eh_handler_6b7280:
mov eax, offset _eh_funcinfo_6b7280
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
