.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _EntryInfoNodePool__release:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_544a30:byte
public _eh_unwind_544a30_0
public _eh_handler_544a30
.text segment byte public use32 'CODE'
_eh_unwind_544a30_0:
mov eax, dword ptr [ebp - 020h]
push eax
call near ptr _EntryInfoNodePool__release
pop ecx
ret
_eh_handler_544a30:
mov eax, offset _eh_funcinfo_544a30
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
