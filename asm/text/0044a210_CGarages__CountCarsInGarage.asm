.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CGarages31FindSafeHouseIndexForGarageTypeEi:near
extern unk_96abea:byte
public CGarages__CountCarsInGarage
public loc_44a22f
public loc_44a236
.text segment byte public use32 'CODE'
CGarages__CountCarsInGarage:
movzx eax, byte ptr [esp + 4]
push eax
xor edx, edx
call near ptr _ZN8CGarages31FindSafeHouseIndexForGarageTypeEi
shl eax, 8
add esp, 4
add eax, offset unk_96abea
mov ecx, 4
lea ecx, [ecx]
loc_44a22f:
cmp word ptr [eax], 0
je short loc_44a236
inc edx
loc_44a236:
add eax, 040h
dec ecx
jne short loc_44a22f
mov eax, edx
ret
db 09h
.text ends
end
