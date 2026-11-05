.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTask_86DB48__destructor:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_634150:byte
public _eh_unwind_634150_0
public _eh_handler_634150
.text segment byte public use32 'CODE'
_eh_unwind_634150_0:
mov ecx, dword ptr [ebp - 01Ch]
jmp near ptr CTask_86DB48__destructor
_eh_handler_634150:
mov eax, offset _eh_funcinfo_634150
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
