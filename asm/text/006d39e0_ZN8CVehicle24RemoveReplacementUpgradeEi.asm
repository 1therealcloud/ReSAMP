.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z15RemoveObjectsCBP7RwFramePv:near
extern _Z15RemoveObjectsCBP8RwObjectPv:near
extern _Z20RwFrameForAllObjectsP7RwFramePFP8RwObjectS2_PvES3_:near
extern _Z21RwFrameForAllChildrenP7RwFramePFS0_S0_PvES1_:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN15CClumpModelInfo14GetFrameFromIdEP7RpClumpi:near
extern sub_6d3450:near
extern unk_c1cb58:byte
public _ZN8CVehicle24RemoveReplacementUpgradeEi
.text segment byte public use32 'CODE'
_ZN8CVehicle24RemoveReplacementUpgradeEi:
push ebx
mov ebx, dword ptr [esp + 8]
push esi
push edi
mov esi, ecx
mov eax, dword ptr [esi + 018h]
push ebx
push eax
call near ptr _ZN15CClumpModelInfo14GetFrameFromIdEP7RpClumpi
lea ecx, [esp + 018h]
push ecx
mov edi, eax
push offset _Z15RemoveObjectsCBP8RwObjectPv
push edi
mov dword ptr [esp + 024h], 0
call near ptr _Z20RwFrameForAllObjectsP7RwFramePFP8RwObjectS2_PvES3_
lea edx, [esp + 024h]
push edx
push offset _Z15RemoveObjectsCBP7RwFramePv
push edi
call near ptr _Z21RwFrameForAllChildrenP7RwFramePFS0_S0_PvES1_
movsx eax, word ptr [esi + 022h]
mov ecx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov eax, dword ptr [ecx + 01Ch]
push ebx
push eax
call near ptr _ZN15CClumpModelInfo14GetFrameFromIdEP7RpClumpi
mov edx, dword ptr [esi + 018h]
push edi
push offset sub_6d3450
push eax
mov dword ptr ds:[unk_c1cb58], edx
call near ptr _Z20RwFrameForAllObjectsP7RwFramePFP8RwObjectS2_PvES3_
add esp, 034h
pop edi
pop esi
pop ebx
ret 4
.text ends
end
