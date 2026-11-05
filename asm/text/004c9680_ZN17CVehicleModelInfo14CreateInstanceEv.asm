.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13RpAtomicCloneP8RpAtomic:near
extern _Z13RwFrameCreatev:near
extern _Z15RwFrameAddChildP7RwFrameS0_:near
extern _Z16RpAtomicSetFrameP8RpAtomicP7RwFrame:near
extern _Z16RpClumpAddAtomicP7RpClumpP8RpAtomic:near
extern _Z16RwFrameTransformP7RwFramePK11RwMatrixTag15RwOpCombineType:near
extern _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_:near
extern _ZN15CClumpModelInfo14CreateInstanceEv:near
extern _ZN15CClumpModelInfo14GetFrameFromIdEP7RpClumpi:near
extern _ZN17CVehicleModelInfo12ms_compsUsedE:byte
extern _ZN17CVehicleModelInfo15ChooseComponentEv:near
extern _ZN17CVehicleModelInfo21ChooseSecondComponentEv:near
extern _ZN17CVehicleModelInfo25SetEnvironmentMapAtomicCBEP8RpAtomicPv:near
extern unk_b4e479:byte
public _ZN17CVehicleModelInfo14CreateInstanceEv
public loc_4c96b5
public loc_4c96c8
public loc_4c96cf
public loc_4c9739
public loc_4c97a7
public loc_4c97b1
public loc_4c97bf
.text segment byte public use32 'CODE'
_ZN17CVehicleModelInfo14CreateInstanceEv:
sub esp, 8
push esi
push edi
mov esi, ecx
call near ptr _ZN15CClumpModelInfo14CreateInstanceEv
mov edi, eax
mov eax, dword ptr [esi + 05Ch]
mov cl, byte ptr [eax + 030Ch]
test cl, cl
mov dword ptr [esp + 0Ch], edi
je near ptr loc_4c97b1
mov eax, dword ptr [esi + 03Ch]
cmp eax, 9
je short loc_4c96b5
cmp eax, 0Ah
je short loc_4c96b5
cmp eax, 5
jge short loc_4c96c8
loc_4c96b5:
push 1
push edi
call near ptr _ZN15CClumpModelInfo14GetFrameFromIdEP7RpClumpi
add esp, 8
test eax, eax
mov dword ptr [esp + 8], eax
jne short loc_4c96cf
loc_4c96c8:
mov ecx, dword ptr [edi + 4]
mov dword ptr [esp + 8], ecx
loc_4c96cf:
push ebx
push ebp
mov ecx, esi
call near ptr _ZN17CVehicleModelInfo15ChooseComponentEv
mov ebx, eax
cmp ebx, -1
je short loc_4c9739
mov edx, dword ptr [esi + 05Ch]
mov eax, dword ptr [edx + ebx*4 + 02F4h]
test eax, eax
je short loc_4c9739
push eax
call near ptr _Z13RpAtomicCloneP8RpAtomic
mov ebp, eax
call near ptr _Z13RwFrameCreatev
mov edi, eax
mov eax, dword ptr [esi + 05Ch]
mov ecx, dword ptr [eax + ebx*4 + 02F4h]
mov edx, dword ptr [ecx + 4]
push 0
add edx, 010h
push edx
push edi
call near ptr _Z16RwFrameTransformP7RwFramePK11RwMatrixTag15RwOpCombineType
push edi
push ebp
call near ptr _Z16RpAtomicSetFrameP8RpAtomicP7RwFrame
mov eax, dword ptr [esp + 02Ch]
push ebp
push eax
call near ptr _Z16RpClumpAddAtomicP7RpClumpP8RpAtomic
mov ecx, dword ptr [esp + 030h]
push edi
push ecx
call near ptr _Z15RwFrameAddChildP7RwFrameS0_
mov edi, dword ptr [esp + 03Ch]
add esp, 028h
loc_4c9739:
mov ecx, esi
mov byte ptr ds:[_ZN17CVehicleModelInfo12ms_compsUsedE], bl
call near ptr _ZN17CVehicleModelInfo21ChooseSecondComponentEv
mov ebx, eax
cmp ebx, -1
je short loc_4c97a7
mov edx, dword ptr [esi + 05Ch]
mov eax, dword ptr [edx + ebx*4 + 02F4h]
test eax, eax
je short loc_4c97a7
push eax
call near ptr _Z13RpAtomicCloneP8RpAtomic
mov ebp, eax
call near ptr _Z13RwFrameCreatev
mov edi, eax
mov eax, dword ptr [esi + 05Ch]
mov ecx, dword ptr [eax + ebx*4 + 02F4h]
mov edx, dword ptr [ecx + 4]
push 0
add edx, 010h
push edx
push edi
call near ptr _Z16RwFrameTransformP7RwFramePK11RwMatrixTag15RwOpCombineType
push edi
push ebp
call near ptr _Z16RpAtomicSetFrameP8RpAtomicP7RwFrame
mov eax, dword ptr [esp + 02Ch]
push ebp
push eax
call near ptr _Z16RpClumpAddAtomicP7RpClumpP8RpAtomic
mov ecx, dword ptr [esp + 030h]
push edi
push ecx
call near ptr _Z15RwFrameAddChildP7RwFrameS0_
mov edi, dword ptr [esp + 03Ch]
add esp, 028h
loc_4c97a7:
pop ebp
mov byte ptr ds:[unk_b4e479], bl
pop ebx
jmp short loc_4c97bf
loc_4c97b1:
mov byte ptr ds:[_ZN17CVehicleModelInfo12ms_compsUsedE], 0FFh
mov byte ptr ds:[unk_b4e479], 0FFh
loc_4c97bf:
push 0
push offset _ZN17CVehicleModelInfo25SetEnvironmentMapAtomicCBEP8RpAtomicPv
push edi
call near ptr _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_
add esp, 0Ch
mov eax, edi
pop edi
pop esi
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
