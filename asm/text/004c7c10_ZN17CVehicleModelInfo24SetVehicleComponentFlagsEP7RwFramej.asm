.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z20RwFrameForAllObjectsP7RwFramePFP8RwObjectS2_PvES3_:near
extern _ZN17CVehicleModelInfo15SetAtomicFlagCBEP8RwObjectPv:near
extern unk_c2b9dc:byte
public _ZN17CVehicleModelInfo24SetVehicleComponentFlagsEP7RwFramej
public loc_4c7c43
public loc_4c7c5e
public loc_4c7c79
public loc_4c7c81
public loc_4c7c94
public loc_4c7c98
public loc_4c7ca1
public loc_4c7ca8
public loc_4c7cb6
public loc_4c7cc9
public loc_4c7cdc
public loc_4c7ce8
public loc_4c7cf2
public loc_4c7d00
public loc_4c7d15
.text segment byte public use32 'CODE'
_ZN17CVehicleModelInfo24SetVehicleComponentFlagsEP7RwFramej:
push ebx
mov ebx, dword ptr [esp + 0Ch]
push esi
mov esi, dword ptr [esp + 0Ch]
push edi
movzx edi, byte ptr [ecx + 04Ah]
imul edi, edi, 0E0h
add edi, offset unk_c2b9dc
test bh, 010h
je short loc_4c7c43
push 080h
push offset _ZN17CVehicleModelInfo15SetAtomicFlagCBEP8RwObjectPv
push esi
call near ptr _Z20RwFrameForAllObjectsP7RwFramePFP8RwObjectS2_PvES3_
add esp, 0Ch
loc_4c7c43:
test ebx, 0400000h
je short loc_4c7c5e
push 0400h
push offset _ZN17CVehicleModelInfo15SetAtomicFlagCBEP8RwObjectPv
push esi
call near ptr _Z20RwFrameForAllObjectsP7RwFramePFP8RwObjectS2_PvES3_
add esp, 0Ch
loc_4c7c5e:
test ebx, 040000h
je short loc_4c7c79
push 02000h
push offset _ZN17CVehicleModelInfo15SetAtomicFlagCBEP8RwObjectPv
push esi
call near ptr _Z20RwFrameForAllObjectsP7RwFramePFP8RwObjectS2_PvES3_
add esp, 0Ch
loc_4c7c79:
test bl, bl
jns short loc_4c7c81
push 010h
jmp short loc_4c7ca8
loc_4c7c81:
test bh, 1
je short loc_4c7c98
test byte ptr [edi + 0CCh], 1
jne short loc_4c7c94
test bl, 060h
jne short loc_4c7c98
loc_4c7c94:
push 020h
jmp short loc_4c7ca8
loc_4c7c98:
test bl, 020h
je short loc_4c7ca1
push 4
jmp short loc_4c7ca8
loc_4c7ca1:
test bl, 040h
je short loc_4c7cb6
push 8
loc_4c7ca8:
push offset _ZN17CVehicleModelInfo15SetAtomicFlagCBEP8RwObjectPv
push esi
call near ptr _Z20RwFrameForAllObjectsP7RwFramePFP8RwObjectS2_PvES3_
add esp, 0Ch
loc_4c7cb6:
test bh, bh
jns short loc_4c7cdc
mov eax, dword ptr [edi + 0CCh]
test eax, eax
js short loc_4c7cc9
test bh, 060h
je short loc_4c7cdc
loc_4c7cc9:
push 08000h
push offset _ZN17CVehicleModelInfo15SetAtomicFlagCBEP8RwObjectPv
push esi
call near ptr _Z20RwFrameForAllObjectsP7RwFramePFP8RwObjectS2_PvES3_
add esp, 0Ch
loc_4c7cdc:
test bh, 020h
je short loc_4c7ce8
push 0100h
jmp short loc_4c7cf2
loc_4c7ce8:
test bh, 040h
je short loc_4c7d00
push 0200h
loc_4c7cf2:
push offset _ZN17CVehicleModelInfo15SetAtomicFlagCBEP8RwObjectPv
push esi
call near ptr _Z20RwFrameForAllObjectsP7RwFramePFP8RwObjectS2_PvES3_
add esp, 0Ch
loc_4c7d00:
test bh, 4
je short loc_4c7d15
push 040h
push offset _ZN17CVehicleModelInfo15SetAtomicFlagCBEP8RwObjectPv
push esi
call near ptr _Z20RwFrameForAllObjectsP7RwFramePFP8RwObjectS2_PvES3_
add esp, 0Ch
loc_4c7d15:
pop edi
pop esi
pop ebx
ret 8
db 090h,090h,090h,090h,090h
.text ends
end
