.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_:near
extern _ZN17CVehicleModelInfo19SetAtomicRendererCBEP8RpAtomicPv:near
extern _ZN17CVehicleModelInfo24SetAtomicRendererCB_BoatEP8RpAtomicPv:near
extern _ZN17CVehicleModelInfo25SetAtomicRendererCB_TrainEP8RpAtomicPv:near
extern _ZN17CVehicleModelInfo28SetAtomicRendererCB_RealHeliEP8RpAtomicPv:near
extern _ZN17CVehicleModelInfo30SetAtomicRendererCB_BigVehicleEP8RpAtomicPv:near
public _ZN17CVehicleModelInfo24SetAtomicRenderCallbacksEv
public loc_4c7b2c
public loc_4c7b4e
public loc_4c7b62
public loc_4c7b71
.text segment byte public use32 'CODE'
_ZN17CVehicleModelInfo24SetAtomicRenderCallbacksEv:
mov eax, dword ptr [ecx + 03Ch]
cmp eax, 6
jne short loc_4c7b2c
mov eax, dword ptr [ecx + 01Ch]
push 0
push offset _ZN17CVehicleModelInfo25SetAtomicRendererCB_TrainEP8RpAtomicPv
push eax
call near ptr _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_
add esp, 0Ch
ret
loc_4c7b2c:
cmp eax, 8
je short loc_4c7b71
cmp eax, 4
je short loc_4c7b71
cmp eax, 5
mov ecx, dword ptr [ecx + 01Ch]
push ecx
jne short loc_4c7b4e
push offset _ZN17CVehicleModelInfo24SetAtomicRendererCB_BoatEP8RpAtomicPv
push ecx
call near ptr _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_
add esp, 0Ch
ret
loc_4c7b4e:
cmp eax, 3
jne short loc_4c7b62
push offset _ZN17CVehicleModelInfo28SetAtomicRendererCB_RealHeliEP8RpAtomicPv
push ecx
call near ptr _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_
add esp, 0Ch
ret
loc_4c7b62:
push offset _ZN17CVehicleModelInfo19SetAtomicRendererCBEP8RpAtomicPv
push ecx
call near ptr _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_
add esp, 0Ch
ret
loc_4c7b71:
mov ecx, dword ptr [ecx + 01Ch]
push 0
push offset _ZN17CVehicleModelInfo30SetAtomicRendererCB_BigVehicleEP8RpAtomicPv
push ecx
call near ptr _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
