.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK8CVehicle23IsLawEnforcementVehicleEv:near
public _ZNK8CVehicle9UsesSirenEv
public loc_6d848c
public loc_6d848f
public loc_6d8492
public loc_6d84a0
public loc_6d84ac
.text segment byte public use32 'CODE'
_ZNK8CVehicle9UsesSirenEv:
movsx eax, word ptr [ecx + 022h]
add eax, 0FFFFFE69h
cmp eax, 019h
db 077h,014h ; ja 0x6d8492
db 0Fh,0B6h,080h ; movzx eax, byte ptr [eax + 0x6d84ac]
dd offset loc_6d84ac
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x6d84a0]
dd offset loc_6d84a0
loc_6d848c:
mov al, 1
ret
loc_6d848f:
xor al, al
ret
loc_6d8492:
call near ptr _ZNK8CVehicle23IsLawEnforcementVehicleEv
test al, al
setne al
ret
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_6d84a0:
dd offset loc_6d848c
dd offset loc_6d848f
dd offset loc_6d8492
loc_6d84ac:
db 00h,02h,02h,02h,02h,02h,02h,02h,02h,00h,02h,02h,02h,02h,02h,02h
db 00h,02h,02h,02h,02h,02h,02h,02h,02h,01h,090h,090h,090h,090h,090h,090h
db 090h,090h,090h,090h
.text ends
end
