.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _CEvent_85ADC0__destructor:near
extern _ZN5CTaskdlEPv:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_6488f0:byte
public _eh_unwind_6488f0_8
public _eh_unwind_6488f0_0
public _eh_handler_6488f0
.text segment byte public use32 'CODE'
_eh_unwind_6488f0_8:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_6488f0_0:
lea ecx, [ebp - 020h]
jmp near ptr _CEvent_85ADC0__destructor
_eh_handler_6488f0:
mov eax, offset _eh_funcinfo_6488f0
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh
.text ends
end
