.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _CTaskAllocator_870E30__destructor:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_69bb80:byte
public _eh_unwind_69bb80_0
public _eh_handler_69bb80
.text segment byte public use32 'CODE'
_eh_unwind_69bb80_0:
mov ecx, dword ptr [ebp - 010h]
jmp near ptr _CTaskAllocator_870E30__destructor
_eh_handler_69bb80:
mov eax, offset _eh_funcinfo_69bb80
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
