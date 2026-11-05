.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN22CAETwinLoopSoundEntityD2Ev:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_6d0a10:byte
extern sub_447000:near
public _eh_unwind_6d0a10_0
public _eh_unwind_6d0a10_1
public _eh_handler_6d0a10
.text segment byte public use32 'CODE'
_eh_unwind_6d0a10_0:
mov ecx, dword ptr [ebp - 010h]
jmp near ptr sub_447000
_eh_unwind_6d0a10_1:
mov ecx, dword ptr [ebp - 010h]
add ecx, 0184h
jmp near ptr _ZN22CAETwinLoopSoundEntityD2Ev
_eh_handler_6d0a10:
mov eax, offset _eh_funcinfo_6d0a10
jmp near ptr ___CxxFrameHandler
.text ends
end
