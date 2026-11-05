.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CEventPedEnteredMyVehicle__dtor:near
extern _CEvent_86CCC0__destructor:near
extern _ZN11CEventInAirD2Ev:near
extern _ZN12CEventDamageD2Ev:near
extern _ZN15CEventAreaCodesD2Ev:near
extern _ZN15CEventEscalatorD2Ev:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_607e30:byte
public _eh_unwind_607e30_0
public _eh_unwind_607e30_1
public _eh_unwind_607e30_2
public _eh_unwind_607e30_3
public _eh_unwind_607e30_4
public _eh_unwind_607e30_5
public _eh_handler_607e30
.text segment byte public use32 'CODE'
_eh_unwind_607e30_0:
lea ecx, [ebp - 070h]
jmp near ptr _ZN11CEventInAirD2Ev
_eh_unwind_607e30_1:
lea ecx, [ebp - 070h]
jmp near ptr _CEvent_86CCC0__destructor
_eh_unwind_607e30_2:
lea ecx, [ebp - 070h]
jmp near ptr _ZN15CEventAreaCodesD2Ev
_eh_unwind_607e30_3:
lea ecx, [ebp - 070h]
jmp near ptr _ZN15CEventEscalatorD2Ev
_eh_unwind_607e30_4:
lea ecx, [ebp - 070h]
jmp near ptr CEventPedEnteredMyVehicle__dtor
_eh_unwind_607e30_5:
lea ecx, [ebp - 050h]
jmp near ptr _ZN12CEventDamageD2Ev
_eh_handler_607e30:
mov eax, offset _eh_funcinfo_607e30
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
