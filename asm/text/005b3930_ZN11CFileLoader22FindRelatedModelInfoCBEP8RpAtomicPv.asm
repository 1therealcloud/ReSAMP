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
extern _ZN10CModelInfo12GetModelInfoEPKcPi:near
extern _ZN18CVisibilityPlugins17SetModelInfoIndexEP8RpAtomici:near
extern _ZN18CVisibilityPlugins23SetAtomicRenderCallbackEP8RpAtomicPFS1_S1_E:near
extern _ZN22CDamageAtomicModelInfo16SetDamagedAtomicEP8RpAtomic:near
public _ZN11CFileLoader22FindRelatedModelInfoCBEP8RpAtomicPv
public loc_5b3998
public loc_5b399e
public loc_5b39c4
.text segment byte public use32 'CODE'
_ZN11CFileLoader22FindRelatedModelInfoCBEP8RpAtomicPv:
sub esp, 01Ch
push esi
mov esi, dword ptr [esp + 024h]
mov eax, dword ptr [esi + 4]
lea ecx, [esp + 024h]
push ecx
lea edx, [esp + 0Ch]
push edx
push eax
call near ptr _Z16GetFrameNodeNameP7RwFrame
add esp, 4
push eax
call near ptr _Z16GetNameAndDamagePKcPcRb
lea eax, [esp + 010h]
push eax
lea ecx, [esp + 018h]
push ecx
call near ptr _ZN10CModelInfo12GetModelInfoEPKcPi
add esp, 014h
test eax, eax
je short loc_5b39c4
mov edx, dword ptr [eax]
push edi
mov ecx, eax
call dword ptr [edx + 4]
push 0
push esi
mov edi, eax
call near ptr _ZN18CVisibilityPlugins23SetAtomicRenderCallbackEP8RpAtomicPFS1_S1_E
mov al, byte ptr [esp + 030h]
add esp, 8
test al, al
mov ecx, edi
je short loc_5b3998
mov eax, dword ptr [edi]
call dword ptr [eax + 8]
push esi
mov ecx, eax
call near ptr _ZN22CDamageAtomicModelInfo16SetDamagedAtomicEP8RpAtomic
jmp short loc_5b399e
loc_5b3998:
mov edx, dword ptr [edi]
push esi
call dword ptr [edx + 03Ch]
loc_5b399e:
mov eax, dword ptr [esp + 02Ch]
push esi
push eax
call near ptr _Z19RpClumpRemoveAtomicP7RpClumpP8RpAtomic
call near ptr _Z13RwFrameCreatev
push eax
push esi
call near ptr _Z16RpAtomicSetFrameP8RpAtomicP7RwFrame
mov ecx, dword ptr [esp + 018h]
push ecx
push esi
call near ptr _ZN18CVisibilityPlugins17SetModelInfoIndexEP8RpAtomici
add esp, 018h
pop edi
loc_5b39c4:
mov eax, esi
pop esi
add esp, 01Ch
ret
db 090h,090h,090h,090h,090h
.text ends
end
