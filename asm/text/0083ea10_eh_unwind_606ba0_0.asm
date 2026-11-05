.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??1CEventAcquaintancePedHate@@UAE@XZ:near
extern CEventAcquaintancePedDislike__dtor:near
extern CEventAcquaintancePedHateBadlyLit__dtor:near
extern CEventAcquaintancePedLike__dtor:near
extern CEventAcquaintancePedRespect__dtor:near
extern CEventSeenCop__dtor:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_606ba0:byte
public _eh_unwind_606ba0_0
public _eh_unwind_606ba0_1
public _eh_unwind_606ba0_2
public _eh_unwind_606ba0_3
public _eh_unwind_606ba0_5
public _eh_unwind_606ba0_4
public _eh_unwind_606ba0_6
public _eh_handler_606ba0
.text segment byte public use32 'CODE'
_eh_unwind_606ba0_0:
lea ecx, [ebp - 04Ch]
jmp near ptr CEventAcquaintancePedRespect__dtor
_eh_unwind_606ba0_1:
lea ecx, [ebp - 04Ch]
jmp near ptr CEventAcquaintancePedLike__dtor
_eh_unwind_606ba0_2:
lea ecx, [ebp - 04Ch]
jmp near ptr CEventSeenCop__dtor
_eh_unwind_606ba0_3:
lea ecx, [ebp - 04Ch]
jmp near ptr CEventAcquaintancePedDislike__dtor
_eh_unwind_606ba0_5:
lea ecx, [ebp - 04Ch]
jmp near ptr ??1CEventAcquaintancePedHate@@UAE@XZ
_eh_unwind_606ba0_4:
lea ecx, [ebp - 04Ch]
jmp near ptr ??1CEventAcquaintancePedHate@@UAE@XZ
_eh_unwind_606ba0_6:
lea ecx, [ebp - 034h]
jmp near ptr CEventAcquaintancePedHateBadlyLit__dtor
_eh_handler_606ba0:
mov eax, offset _eh_funcinfo_606ba0
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
