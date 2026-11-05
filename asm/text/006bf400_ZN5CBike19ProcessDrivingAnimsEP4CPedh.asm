.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN5CBike17ProcessRiderAnimsEP4CPedP8CVehicleP13CRideAnimDataP17tBikeHandlingDatas:near
public _ZN5CBike19ProcessDrivingAnimsEP4CPedh
public loc_6bf40f
public loc_6bf42d
.text segment byte public use32 'CODE'
_ZN5CBike19ProcessDrivingAnimsEP4CPedh:
test dword ptr [ecx + 01Ch], 020000h
je short loc_6bf40f
test byte ptr [ecx + 036h], 0F8h
jne short loc_6bf42d
loc_6bf40f:
mov eax, dword ptr [ecx + 063Ch]
push 0
push eax
mov eax, dword ptr [esp + 0Ch]
lea edx, [ecx + 0640h]
push edx
push ecx
push eax
call near ptr _ZN5CBike17ProcessRiderAnimsEP4CPedP8CVehicleP13CRideAnimDataP17tBikeHandlingDatas
add esp, 014h
loc_6bf42d:
ret 8
.text ends
end
