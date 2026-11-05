.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CEventVehicleDamageWeapon__dtor:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_73b550:byte
public _eh_unwind_73b550_0
public _eh_unwind_73b550_1
public _eh_handler_73b550
.text segment byte public use32 'CODE'
_eh_unwind_73b550_0:
lea ecx, [ebp - 02Ch]
jmp near ptr CEventVehicleDamageWeapon__dtor
_eh_unwind_73b550_1:
lea ecx, [ebp - 02Ch]
jmp near ptr CEventVehicleDamageWeapon__dtor
_eh_handler_73b550:
mov eax, offset _eh_funcinfo_73b550
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
