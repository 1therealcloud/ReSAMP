.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CEventVehicleDamage__dtor:near
extern __vt__CEventVehicleDamageWeapon:byte
public CEventVehicleDamageWeapon__dtor
.text segment byte public use32 'CODE'
CEventVehicleDamageWeapon__dtor:
mov dword ptr [ecx], offset __vt__CEventVehicleDamageWeapon
jmp near ptr CEventVehicleDamage__dtor
db 090h,090h,090h,090h,090h
.text ends
end
