.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN5CBike17ProcessRiderAnimsEP4CPedP8CVehicleP13CRideAnimDataP17tBikeHandlingDatas:near
public _ZN9CQuadBike19ProcessDrivingAnimsEP4CPedh
public loc_6ce2a7
.text segment byte public use32 'CODE'
_ZN9CQuadBike19ProcessDrivingAnimsEP4CPedh:
test dword ptr [ecx + 01Ch], 020000h
jne short loc_6ce2a7
mov eax, dword ptr [ecx + 0988h]
push 0
push eax
mov eax, dword ptr [esp + 0Ch]
lea edx, [ecx + 098Ch]
push edx
push ecx
push eax
call near ptr _ZN5CBike17ProcessRiderAnimsEP4CPedP8CVehicleP13CRideAnimDataP17tBikeHandlingDatas
add esp, 014h
loc_6ce2a7:
ret 8
db 090h,090h,090h,090h,090h,090h
.text ends
end
