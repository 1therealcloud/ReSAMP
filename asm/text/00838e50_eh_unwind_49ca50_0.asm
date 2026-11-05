.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdlPv:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_49ca50:byte
public _eh_unwind_49ca50_0
public _eh_handler_49ca50
.text segment byte public use32 'CODE'
_eh_unwind_49ca50_0:
mov eax, dword ptr [ebp - 010h]
push eax
call near ptr _ZdlPv
pop ecx
ret
_eh_handler_49ca50:
mov eax, offset _eh_funcinfo_49ca50
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
