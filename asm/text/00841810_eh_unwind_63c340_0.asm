.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleD2Ev:near
extern _ZdlPv:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_63c340:byte
public _eh_unwind_63c340_0
public _eh_unwind_63c340_1
public _eh_handler_63c340
.text segment byte public use32 'CODE'
_eh_unwind_63c340_0:
mov ecx, dword ptr [ebp - 01Ch]
jmp near ptr _ZN11CTaskSimpleD2Ev
_eh_unwind_63c340_1:
mov eax, dword ptr [ebp + 0Ch]
push eax
call near ptr _ZdlPv
pop ecx
ret
_eh_handler_63c340:
mov eax, offset _eh_funcinfo_63c340
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh
.text ends
end
