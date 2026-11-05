.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CEventVehicleDamageWeapon__dtor:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_65d780:byte
public _eh_unwind_65d780_5
public _eh_unwind_65d780_6
public _eh_handler_65d780
.text segment byte public use32 'CODE'
_eh_unwind_65d780_5:
lea ecx, [ebp - 04Ch]
jmp near ptr CEventVehicleDamageWeapon__dtor
_eh_unwind_65d780_6:
lea ecx, [ebp - 02Ch]
jmp near ptr CEventVehicleDamageWeapon__dtor
_eh_handler_65d780:
mov eax, offset _eh_funcinfo_65d780
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
