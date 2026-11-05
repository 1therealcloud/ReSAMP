.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13RwFrameCreatev:near
extern _Z16GetFrameNodeNameP7RwFrame:near
extern _Z16GetNameAndDamagePKcPcRb:near
extern _Z16RpAtomicSetFrameP8RpAtomicP7RwFrame:near
extern _Z19RpClumpRemoveAtomicP7RpClumpP8RpAtomic:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN18CVisibilityPlugins17SetModelInfoIndexEP8RpAtomici:near
extern _ZN18CVisibilityPlugins23SetAtomicRenderCallbackEP8RpAtomicPFS1_S1_E:near
extern _ZN22CDamageAtomicModelInfo16SetDamagedAtomicEP8RpAtomic:near
extern unk_b71840:byte
public _ZN11CFileLoader21SetRelatedModelInfoCBEP8RpAtomicPv
public loc_5371ac
public loc_5371b2
.text segment byte public use32 'CODE'
_ZN11CFileLoader21SetRelatedModelInfoCBEP8RpAtomicPv:
mov eax, dword ptr ds:[unk_b71840]
mov ecx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov edx, dword ptr [ecx]
sub esp, 018h
push esi
push edi
call dword ptr [edx + 4]
mov esi, dword ptr [esp + 024h]
lea ecx, [esp + 024h]
push ecx
lea edx, [esp + 0Ch]
mov edi, eax
mov eax, dword ptr [esi + 4]
push edx
push eax
call near ptr _Z16GetFrameNodeNameP7RwFrame
add esp, 4
push eax
call near ptr _Z16GetNameAndDamagePKcPcRb
push 0
push esi
call near ptr _ZN18CVisibilityPlugins23SetAtomicRenderCallbackEP8RpAtomicPFS1_S1_E
mov al, byte ptr [esp + 038h]
add esp, 014h
test al, al
mov ecx, edi
je short loc_5371ac
mov eax, dword ptr [edi]
call dword ptr [eax + 8]
push esi
mov ecx, eax
call near ptr _ZN22CDamageAtomicModelInfo16SetDamagedAtomicEP8RpAtomic
jmp short loc_5371b2
loc_5371ac:
mov edx, dword ptr [edi]
push esi
call dword ptr [edx + 03Ch]
loc_5371b2:
mov eax, dword ptr [esp + 028h]
push esi
push eax
call near ptr _Z19RpClumpRemoveAtomicP7RpClumpP8RpAtomic
call near ptr _Z13RwFrameCreatev
push eax
push esi
call near ptr _Z16RpAtomicSetFrameP8RpAtomicP7RwFrame
mov ecx, dword ptr ds:[unk_b71840]
push ecx
push esi
call near ptr _ZN18CVisibilityPlugins17SetModelInfoIndexEP8RpAtomici
add esp, 018h
pop edi
mov eax, esi
pop esi
add esp, 018h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
