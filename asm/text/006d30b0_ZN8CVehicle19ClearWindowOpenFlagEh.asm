.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z20RwFrameForAllObjectsP7RwFramePFP8RwObjectS2_PvES3_:near
extern _ZN15CClumpModelInfo14GetFrameFromIdEP7RpClumpi:near
extern _ZN17CVehicleModelInfo17ClearAtomicFlagCBEP8RwObjectPv:near
public _ZN8CVehicle19ClearWindowOpenFlagEh
public loc_6d30d9
.text segment byte public use32 'CODE'
_ZN8CVehicle19ClearWindowOpenFlagEh:
movzx eax, byte ptr [esp + 4]
mov ecx, dword ptr [ecx + 018h]
push eax
push ecx
call near ptr _ZN15CClumpModelInfo14GetFrameFromIdEP7RpClumpi
add esp, 8
test eax, eax
je short loc_6d30d9
push 01000h
push offset _ZN17CVehicleModelInfo17ClearAtomicFlagCBEP8RwObjectPv
push eax
call near ptr _Z20RwFrameForAllObjectsP7RwFramePFP8RwObjectS2_PvES3_
add esp, 0Ch
loc_6d30d9:
ret 4
db 090h,090h,090h,090h
.text ends
end
