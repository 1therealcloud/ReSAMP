.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN19CEventScriptCommandD2Ev:near
extern _ZN5CTaskdlEPv:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_601420:byte
public _eh_unwind_601420_0
public _eh_unwind_601420_1
public _eh_unwind_601420_2
public _eh_unwind_601420_3
public _eh_unwind_601420_4
public _eh_unwind_601420_5
public _eh_handler_601420
.text segment byte public use32 'CODE'
_eh_unwind_601420_0:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_601420_1:
lea ecx, [ebp - 03Ch]
jmp near ptr _ZN19CEventScriptCommandD2Ev
_eh_unwind_601420_2:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_601420_3:
lea ecx, [ebp - 03Ch]
jmp near ptr _ZN19CEventScriptCommandD2Ev
_eh_unwind_601420_4:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_601420_5:
lea ecx, [ebp - 024h]
jmp near ptr _ZN19CEventScriptCommandD2Ev
_eh_handler_601420:
mov eax, offset _eh_funcinfo_601420
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
