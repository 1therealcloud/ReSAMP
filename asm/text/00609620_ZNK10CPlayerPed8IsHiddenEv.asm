.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK9CPhysical16GetLightingTotalEv:near
extern g_blendDistInv_:byte
public _ZNK10CPlayerPed8IsHiddenEv
public loc_609643
.text segment byte public use32 'CODE'
_ZNK10CPlayerPed8IsHiddenEv:
mov eax, dword ptr [ecx + 046Ch]
test ah, 1
jne short loc_609643
call near ptr _ZNK9CPhysical16GetLightingTotalEv
fcomp dword ptr ds:[g_blendDistInv_]
fnstsw ax
test ah, 041h
jp short loc_609643
mov eax, 1
ret
loc_609643:
xor eax, eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
