.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN22CAETwinLoopSoundEntityD2Ev:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_506b20:byte
extern sub_447000:near
public _eh_unwind_506b20_0
public _eh_unwind_506b20_1
public _eh_handler_506b20
.text segment byte public use32 'CODE'
_eh_unwind_506b20_0:
mov ecx, dword ptr [ebp - 010h]
jmp near ptr sub_447000
_eh_unwind_506b20_1:
mov ecx, dword ptr [ebp - 010h]
add ecx, 09Ch
jmp near ptr _ZN22CAETwinLoopSoundEntityD2Ev
_eh_handler_506b20:
mov eax, offset _eh_funcinfo_506b20
jmp near ptr ___CxxFrameHandler
.text ends
end
