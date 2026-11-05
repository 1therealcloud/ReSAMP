.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _CTaskAllocator_870E48__destructor:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_69c3f0:byte
public _eh_unwind_69c3f0_0
public _eh_handler_69c3f0
.text segment byte public use32 'CODE'
_eh_unwind_69c3f0_0:
lea ecx, [ebp - 018h]
jmp near ptr _CTaskAllocator_870E48__destructor
_eh_handler_69c3f0:
mov eax, offset _eh_funcinfo_69c3f0
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
