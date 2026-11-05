.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _CEvent_8701A8__destructor:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_6754d0:byte
public _eh_unwind_6754d0_0
public _eh_unwind_6754d0_1
public _eh_handler_6754d0
.text segment byte public use32 'CODE'
_eh_unwind_6754d0_0:
lea ecx, [ebp - 044h]
jmp near ptr _CEvent_8701A8__destructor
_eh_unwind_6754d0_1:
lea ecx, [ebp - 028h]
jmp near ptr _CEvent_8701A8__destructor
_eh_handler_6754d0:
mov eax, offset _eh_funcinfo_6754d0
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
