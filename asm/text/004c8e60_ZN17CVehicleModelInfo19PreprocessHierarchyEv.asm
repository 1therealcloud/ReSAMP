.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13GetFirstChildP7RwFrame:near
extern _Z13RpAtomicCloneP8RpAtomic:near
extern _Z13RwFrameCreatev:near
extern _Z14GetFirstObjectP7RwFrame:near
extern _Z14RwFrameDestroyP7RwFrame:near
extern _Z15RwFrameAddChildP7RwFrameS0_:near
extern _Z16RpAtomicSetFrameP8RpAtomicP7RwFrame:near
extern _Z16RpClumpAddAtomicP7RpClumpP8RpAtomic:near
extern _Z18RwFrameRemoveChildP7RwFrame:near
extern _Z19RpClumpRemoveAtomicP7RpClumpP8RpAtomic:near
extern _Z20RwFrameForAllObjectsP7RwFramePFP8RwObjectS2_PvES3_:near
extern _Z20RwFrameUpdateObjectsP7RwFrame:near
extern _Z20RwV3dTransformPointsP5RwV3dPKS_iPK11RwMatrixTag:near
extern _Z21RwFrameForAllChildrenP7RwFramePFS0_S0_PvES1_:near
extern _Z23GetOkAndDamagedAtomicCBP8RwObjectPv:near
extern _Z27AtomicDefaultRenderCallBackP8RpAtomic:near
extern _ZN11CQuaternion3SetERK11RwMatrixTag:near
extern _ZN15CClumpModelInfo17FindFrameFromIdCBEP7RwFramePv:near
extern _ZN15CClumpModelInfo28FindFrameFromNameWithoutIdCBEP7RwFramePv:near
extern _ZN17CVehicleModelInfo15ms_vehicleDescsE:byte
extern _ZN17CVehicleModelInfo16CollapseFramesCBEP7RwFramePv:near
extern _ZN17CVehicleModelInfo24SetVehicleComponentFlagsEP7RwFramej:near
extern _ZN18CVisibilityPlugins19GetFrameHierarchyIdEP7RwFrame:near
extern _ZN18CVisibilityPlugins19RenderWheelAtomicCBEP8RpAtomic:near
extern _ZN18CVisibilityPlugins23SetAtomicRenderCallbackEP8RpAtomicPFS1_S1_E:near
extern unk_85c654:byte
extern unk_8a7784:byte
extern unk_c2b9dc:byte
public _ZN17CVehicleModelInfo19PreprocessHierarchyEv
public loc_4c8eb0
public loc_4c8f40
public loc_4c8f69
public loc_4c8f7b
public loc_4c8ff6
public loc_4c9042
public loc_4c9082
public loc_4c90a0
public loc_4c90bb
public loc_4c90c4
public loc_4c90c7
public loc_4c90de
public loc_4c90f0
public loc_4c913d
public loc_4c91a1
public loc_4c91b7
public loc_4c91bb
public loc_4c92cf
public loc_4c92f9
public loc_4c9333
public loc_4c934a
.text segment byte public use32 'CODE'
_ZN17CVehicleModelInfo19PreprocessHierarchyEv:
push ebp
mov ebp, esp
and esp, 0FFFFFFF8h
sub esp, 050h
push ebx
push ebp
push esi
push edi
mov edi, ecx
movzx eax, byte ptr [edi + 04Ah]
mov ebx, dword ptr [edi + 03Ch]
imul eax, eax, 0E0h
xor ecx, ecx
add eax, offset unk_c2b9dc
lea ebx, [ebx*4 + _ZN17CVehicleModelInfo15ms_vehicleDescsE]
mov byte ptr [edi + 04Ch], cl
mov dword ptr [esp + 034h], eax
mov eax, dword ptr [ebx]
cmp dword ptr [eax], ecx
mov dword ptr [esp + 014h], ecx
mov dword ptr [esp + 020h], ecx
je near ptr loc_4c90de
mov dword ptr [esp + 01Ch], ecx
xor ebp, ebp
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_4c8eb0:
test dword ptr [eax + ebp*1 + 8], 020208h
je near ptr loc_4c9042
mov edx, dword ptr [edi + 01Ch]
mov dword ptr [esp + 03Ch], ecx
mov eax, dword ptr [eax + ebp*1]
lea ecx, [esp + 038h]
push ecx
mov dword ptr [esp + 03Ch], eax
mov eax, dword ptr [edx + 4]
push offset _ZN15CClumpModelInfo28FindFrameFromNameWithoutIdCBEP7RwFramePv
push eax
call near ptr _Z21RwFrameForAllChildrenP7RwFramePFS0_S0_PvES1_
mov eax, dword ptr [esp + 048h]
add esp, 0Ch
test eax, eax
je near ptr loc_4c9042
mov ecx, dword ptr [ebx]
lea esi, [ecx + ebp*1]
mov ecx, dword ptr [esi + 8]
test cl, 8
je near ptr loc_4c8f7b
lea edx, [eax + 040h]
mov ecx, edx
mov edx, dword ptr [ecx]
mov dword ptr [esp + 048h], edx
mov edx, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [esp + 050h], ecx
mov ecx, dword ptr [esi + 4]
mov esi, dword ptr [edi + 05Ch]
lea ecx, [ecx + ecx*2]
lea ecx, [esi + ecx*4]
mov esi, dword ptr [esp + 048h]
mov dword ptr [ecx], esi
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [esp + 050h]
mov dword ptr [ecx + 8], edx
mov esi, dword ptr [eax + 4]
test esi, esi
je short loc_4c8f69
mov eax, dword ptr [esi + 4]
test eax, eax
je short loc_4c8f69
mov edi, edi
loc_4c8f40:
mov eax, dword ptr [ebx]
mov eax, dword ptr [eax + ebp*1 + 4]
mov edx, dword ptr [edi + 05Ch]
lea ecx, [eax + eax*2]
lea eax, [edx + ecx*4]
lea ecx, [esi + 010h]
push ecx
push 1
push eax
push eax
call near ptr _Z20RwV3dTransformPointsP5RwV3dPKS_iPK11RwMatrixTag
mov esi, dword ptr [esi + 4]
mov eax, dword ptr [esi + 4]
add esp, 010h
test eax, eax
jne short loc_4c8f40
loc_4c8f69:
mov edx, dword ptr [esp + 03Ch]
push edx
call near ptr _Z14RwFrameDestroyP7RwFrame
add esp, 4
jmp near ptr loc_4c9042
loc_4c8f7b:
test ecx, 020000h
je short loc_4c8ff6
mov esi, dword ptr [esi + 4]
lea ecx, [eax + 010h]
mov eax, dword ptr [eax + 4]
push eax
mov dword ptr [esp + 028h], esi
mov dword ptr [esp + 01Ch], ecx
call near ptr _ZN18CVisibilityPlugins19GetFrameHierarchyIdEP7RwFrame
mov edx, dword ptr [esp + 01Ch]
add edx, 030h
mov dword ptr [esp + 030h], eax
mov eax, dword ptr [edx]
mov ecx, dword ptr [edx + 4]
mov edx, dword ptr [edx + 8]
mov dword ptr [esp + 060h], edx
mov edx, dword ptr [edi + 05Ch]
shl esi, 5
lea edx, [esi + edx*1 + 0B4h]
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 060h]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [esp + 01Ch]
add esp, 4
push ecx
mov ecx, dword ptr [esp + 028h]
add ecx, 6
mov dword ptr [edx + 8], eax
mov eax, dword ptr [edi + 05Ch]
shl ecx, 5
add ecx, eax
call near ptr _ZN11CQuaternion3SetERK11RwMatrixTag
mov edx, dword ptr [edi + 05Ch]
mov eax, dword ptr [esp + 02Ch]
mov dword ptr [esi + edx*1 + 0D0h], eax
jmp short loc_4c9042
loc_4c8ff6:
push eax
mov esi, eax
call near ptr _Z14GetFirstObjectP7RwFrame
mov ecx, dword ptr [edi + 01Ch]
push eax
push ecx
mov dword ptr [esp + 038h], eax
call near ptr _Z19RpClumpRemoveAtomicP7RpClumpP8RpAtomic
push esi
call near ptr _Z18RwFrameRemoveChildP7RwFrame
mov edx, dword ptr [ebx]
mov eax, dword ptr [edx + ebp*1 + 8]
add esp, 010h
push eax
push esi
mov ecx, edi
call near ptr _ZN17CVehicleModelInfo24SetVehicleComponentFlagsEP7RwFramej
mov eax, dword ptr [edi + 05Ch]
movsx ecx, byte ptr [eax + 030Ch]
mov edx, dword ptr [esp + 02Ch]
mov dword ptr [eax + ecx*4 + 02F4h], edx
mov eax, dword ptr [edi + 05Ch]
inc byte ptr [eax + 030Ch]
loc_4c9042:
mov eax, dword ptr [ebx]
mov ecx, dword ptr [eax + ebp*1 + 8]
add eax, ebp
test ecx, 0110000h
je short loc_4c90c7
mov dword ptr [esp + 044h], 0
mov ecx, dword ptr [eax + 4]
mov eax, dword ptr [edi + 01Ch]
lea edx, [esp + 040h]
push edx
mov dword ptr [esp + 044h], ecx
mov ecx, dword ptr [eax + 4]
push offset _ZN15CClumpModelInfo17FindFrameFromIdCBEP7RwFramePv
push ecx
call near ptr _Z21RwFrameForAllChildrenP7RwFramePFS0_S0_PvES1_
mov esi, dword ptr [esp + 050h]
add esp, 0Ch
test esi, esi
je short loc_4c90c7
loc_4c9082:
push esi
call near ptr _Z14GetFirstObjectP7RwFrame
add esp, 4
test eax, eax
push esi
jne short loc_4c90a0
call near ptr _Z13GetFirstChildP7RwFrame
mov esi, eax
add esp, 4
test esi, esi
jne short loc_4c9082
jmp short loc_4c90c7
loc_4c90a0:
mov edx, dword ptr [ebx]
mov eax, dword ptr [esp + 020h]
test dword ptr [eax + edx*1 + 8], 010000h
je short loc_4c90bb
call near ptr _Z14GetFirstObjectP7RwFrame
mov dword ptr [esp + 018h], eax
jmp short loc_4c90c4
loc_4c90bb:
call near ptr _Z14GetFirstObjectP7RwFrame
mov dword ptr [esp + 024h], eax
loc_4c90c4:
add esp, 4
loc_4c90c7:
mov eax, dword ptr [ebx]
mov edx, dword ptr [eax + ebp*1 + 0Ch]
add ebp, 0Ch
xor ecx, ecx
cmp edx, ecx
mov dword ptr [esp + 01Ch], ebp
jne near ptr loc_4c8eb0
loc_4c90de:
mov eax, dword ptr [ebx]
cmp dword ptr [eax], ecx
je near ptr loc_4c934a
xor esi, esi
mov dword ptr [esp + 018h], esi
mov edi, edi
loc_4c90f0:
test dword ptr [esi + eax*1 + 8], 020208h
jne near ptr loc_4c9333
mov dword ptr [esp + 030h], ecx
mov ecx, dword ptr [esi + eax*1 + 4]
mov eax, dword ptr [edi + 01Ch]
lea edx, [esp + 02Ch]
push edx
mov dword ptr [esp + 030h], ecx
mov ecx, dword ptr [eax + 4]
push offset _ZN15CClumpModelInfo17FindFrameFromIdCBEP7RwFramePv
push ecx
call near ptr _Z21RwFrameForAllChildrenP7RwFramePFS0_S0_PvES1_
mov eax, dword ptr [esp + 03Ch]
xor ebp, ebp
add esp, 0Ch
cmp eax, ebp
je near ptr loc_4c9333
mov edx, dword ptr [ebx]
test byte ptr [esi + edx*1 + 8], 010h
je short loc_4c913d
inc byte ptr [edi + 04Ch]
loc_4c913d:
mov ecx, dword ptr [ebx]
test byte ptr [esi + ecx*1 + 8], 2
je short loc_4c91bb
push eax
push offset _ZN17CVehicleModelInfo16CollapseFramesCBEP7RwFramePv
push eax
mov dword ptr [esp + 030h], ebp
mov dword ptr [esp + 034h], ebp
call near ptr _Z21RwFrameForAllChildrenP7RwFramePFS0_S0_PvES1_
mov edx, dword ptr [esp + 03Ch]
push edx
call near ptr _Z20RwFrameUpdateObjectsP7RwFrame
mov ecx, dword ptr [esp + 040h]
lea eax, [esp + 034h]
push eax
push offset _Z23GetOkAndDamagedAtomicCBP8RwObjectPv
push ecx
call near ptr _Z20RwFrameForAllObjectsP7RwFramePFP8RwObjectS2_PvES3_
mov eax, dword ptr [esp + 040h]
add esp, 01Ch
cmp eax, ebp
je short loc_4c91b7
mov ecx, dword ptr [esp + 028h]
cmp ecx, ebp
je short loc_4c91b7
mov edx, dword ptr [eax + 048h]
mov dword ptr [ecx + 048h], edx
mov eax, dword ptr [esp + 028h]
cmp dword ptr [eax + 048h], ebp
jne short loc_4c91a1
mov dword ptr [eax + 048h], offset _Z27AtomicDefaultRenderCallBackP8RpAtomic
loc_4c91a1:
mov ecx, dword ptr [ebx]
mov ecx, dword ptr [esi + ecx*1 + 4]
mov eax, dword ptr [edi + 05Ch]
mov edx, 1
shl edx, cl
or dword ptr [eax + 0310h], edx
loc_4c91b7:
mov eax, dword ptr [esp + 030h]
loc_4c91bb:
mov ecx, dword ptr [ebx]
mov edx, dword ptr [esi + ecx*1 + 8]
push edx
push eax
mov ecx, edi
call near ptr _ZN17CVehicleModelInfo24SetVehicleComponentFlagsEP7RwFramej
mov eax, dword ptr [ebx]
mov eax, dword ptr [esi + eax*1 + 8]
test eax, 010004h
je near ptr loc_4c92f9
mov ebp, dword ptr [esp + 014h]
test ebp, ebp
je near ptr loc_4c9333
test eax, 010000h
jne near ptr loc_4c92cf
push ebp
call near ptr _Z13RpAtomicCloneP8RpAtomic
mov ecx, dword ptr [esp + 034h]
mov ebp, eax
push ecx
push ebp
call near ptr _Z16RpAtomicSetFrameP8RpAtomicP7RwFrame
mov edx, dword ptr [edi + 01Ch]
push ebp
push edx
call near ptr _Z16RpClumpAddAtomicP7RpClumpP8RpAtomic
push offset _ZN18CVisibilityPlugins19RenderWheelAtomicCBEP8RpAtomic
push ebp
call near ptr _ZN18CVisibilityPlugins23SetAtomicRenderCallbackEP8RpAtomicPFS1_S1_E
mov eax, dword ptr [ebx]
mov eax, dword ptr [esi + eax*1 + 4]
add esp, 01Ch
cmp eax, 2
je near ptr loc_4c9333
cmp eax, 5
je near ptr loc_4c9333
mov ecx, dword ptr [esp + 034h]
test dword ptr [ecx + 0CCh], 020000000h
je near ptr loc_4c9333
mov edx, dword ptr [esp + 014h]
push edx
call near ptr _Z13RpAtomicCloneP8RpAtomic
mov ebp, eax
call near ptr _Z13RwFrameCreatev
mov esi, eax
push esi
push ebp
call near ptr _Z16RpAtomicSetFrameP8RpAtomicP7RwFrame
mov eax, dword ptr [esp + 03Ch]
push esi
push eax
call near ptr _Z15RwFrameAddChildP7RwFrameS0_
fld dword ptr ds:[unk_8a7784]
mov edx, dword ptr [esi + 01Ch]
fmul dword ptr ds:[unk_85c654]
mov eax, 03F800000h
mov dword ptr [esi + 038h], eax
mov dword ptr [esi + 024h], eax
fstp dword ptr [esi + 040h]
mov dword ptr [esi + 010h], eax
xor eax, eax
or edx, 020003h
mov dword ptr [esi + 020h], eax
mov dword ptr [esi + 018h], eax
mov dword ptr [esi + 014h], eax
mov dword ptr [esi + 034h], eax
mov dword ptr [esi + 030h], eax
mov dword ptr [esi + 028h], eax
mov dword ptr [esi + 048h], eax
mov dword ptr [esi + 044h], eax
mov dword ptr [esi + 01Ch], edx
mov ecx, dword ptr [edi + 01Ch]
push ebp
push ecx
call near ptr _Z16RpClumpAddAtomicP7RpClumpP8RpAtomic
push offset _ZN18CVisibilityPlugins19RenderWheelAtomicCBEP8RpAtomic
push ebp
call near ptr _ZN18CVisibilityPlugins23SetAtomicRenderCallbackEP8RpAtomicPFS1_S1_E
mov esi, dword ptr [esp + 03Ch]
add esp, 024h
jmp short loc_4c9333
loc_4c92cf:
mov eax, dword ptr [esp + 030h]
push eax
push offset _ZN17CVehicleModelInfo16CollapseFramesCBEP7RwFramePv
push eax
call near ptr _Z21RwFrameForAllChildrenP7RwFramePFS0_S0_PvES1_
mov edx, dword ptr [esp + 03Ch]
push edx
call near ptr _Z20RwFrameUpdateObjectsP7RwFrame
push offset _ZN18CVisibilityPlugins19RenderWheelAtomicCBEP8RpAtomic
push ebp
call near ptr _ZN18CVisibilityPlugins23SetAtomicRenderCallbackEP8RpAtomicPFS1_S1_E
add esp, 018h
jmp short loc_4c9333
loc_4c92f9:
test eax, 0200000h
je short loc_4c9333
mov eax, dword ptr [esp + 020h]
cmp eax, ebp
je short loc_4c9333
push eax
call near ptr _Z13RpAtomicCloneP8RpAtomic
mov ebp, eax
mov eax, dword ptr [esp + 034h]
push eax
push ebp
call near ptr _Z16RpAtomicSetFrameP8RpAtomicP7RwFrame
mov ecx, dword ptr [edi + 01Ch]
push ebp
push ecx
call near ptr _Z16RpClumpAddAtomicP7RpClumpP8RpAtomic
push offset _ZN18CVisibilityPlugins19RenderWheelAtomicCBEP8RpAtomic
push ebp
call near ptr _ZN18CVisibilityPlugins23SetAtomicRenderCallbackEP8RpAtomicPFS1_S1_E
add esp, 01Ch
loc_4c9333:
mov eax, dword ptr [ebx]
mov edx, dword ptr [esi + eax*1 + 0Ch]
add esi, 0Ch
xor ecx, ecx
cmp edx, ecx
mov dword ptr [esp + 018h], esi
jne near ptr loc_4c90f0
loc_4c934a:
pop edi
pop esi
pop ebp
pop ebx
mov esp, ebp
pop ebp
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
