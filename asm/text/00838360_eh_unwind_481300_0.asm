.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPedDamageResponseCalculator__dtor:near
extern _ZN12CEventDamageD2Ev:near
extern _ZN30CTaskSimpleCarSetPedInAsDriverD2Ev:near
extern _ZN4CPeddlEPv:near
extern _ZN5CTaskdlEPv:near
extern _ZN7CMatrixD2Ev:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_481300:byte
public _eh_unwind_481300_0
public _eh_unwind_481300_1
public _eh_unwind_481300_2
public _eh_unwind_481300_3
public _eh_unwind_481300_4
public _eh_unwind_481300_5
public _eh_handler_481300
.text segment byte public use32 'CODE'
_eh_unwind_481300_0:
lea ecx, [ebp - 016Ch]
jmp near ptr _ZN7CMatrixD2Ev
_eh_unwind_481300_1:
lea ecx, [ebp - 01A8h]
jmp near ptr CPedDamageResponseCalculator__dtor
_eh_unwind_481300_2:
lea ecx, [ebp - 0B0h]
jmp near ptr _ZN12CEventDamageD2Ev
_eh_unwind_481300_3:
lea ecx, [ebp - 0CCh]
jmp near ptr _ZN30CTaskSimpleCarSetPedInAsDriverD2Ev
_eh_unwind_481300_4:
mov eax, dword ptr [ebp - 01B8h]
push eax
call near ptr _ZN4CPeddlEPv
pop ecx
ret
_eh_unwind_481300_5:
mov eax, dword ptr [ebp - 01B8h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_handler_481300:
mov eax, offset _eh_funcinfo_481300
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
