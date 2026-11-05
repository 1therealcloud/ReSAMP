.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CEventGunShotWhizzedBy__dtor:near
extern CEventGunShot__dtor:near
extern _ZN7CMatrixD2Ev:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_73fb10:byte
public _eh_unwind_73fb10_0
public _eh_unwind_73fb10_1
public _eh_unwind_73fb10_2
public _eh_handler_73fb10
.text segment byte public use32 'CODE'
_eh_unwind_73fb10_0:
lea ecx, [ebp - 040h]
jmp near ptr CEventGunShot__dtor
_eh_unwind_73fb10_1:
lea ecx, [ebp - 074h]
jmp near ptr CEventGunShotWhizzedBy__dtor
_eh_unwind_73fb10_2:
lea ecx, [ebp - 0BCh]
jmp near ptr _ZN7CMatrixD2Ev
_eh_handler_73fb10:
mov eax, offset _eh_funcinfo_73fb10
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
