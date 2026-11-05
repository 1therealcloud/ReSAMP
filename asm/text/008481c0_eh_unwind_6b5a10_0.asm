.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _CEvent_85B2E0__destructor:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_6b5a10:byte
public _eh_unwind_6b5a10_0
public _eh_unwind_6b5a10_1
public _eh_handler_6b5a10
.text segment byte public use32 'CODE'
_eh_unwind_6b5a10_0:
lea ecx, [ebp - 084h]
jmp near ptr _CEvent_85B2E0__destructor
_eh_unwind_6b5a10_1:
lea ecx, [ebp - 048h]
jmp near ptr _CEvent_85B2E0__destructor
_eh_handler_6b5a10:
mov eax, offset _eh_funcinfo_6b5a10
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh
.text ends
end
