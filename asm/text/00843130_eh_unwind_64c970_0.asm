.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _CEvent_85B2E0__destructor:near
extern _ZdlPv:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_64c970:byte
public _eh_unwind_64c970_0
public _eh_unwind_64c970_1
public _eh_handler_64c970
.text segment byte public use32 'CODE'
_eh_unwind_64c970_0:
lea ecx, [ebp - 048h]
jmp near ptr _CEvent_85B2E0__destructor
_eh_unwind_64c970_1:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZdlPv
pop ecx
ret
_eh_handler_64c970:
mov eax, offset _eh_funcinfo_64c970
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh
.text ends
end
