.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z13RpClumpRenderP7RpClump:near
extern _Z14RwMatrixRotateP11RwMatrixTagPK5RwV3df15RwOpCombineType:near
extern _Z17RpHAnimIDGetIndexP16RpHAnimHierarchyi:near
extern _Z17RwMatrixTranslateP11RwMatrixTagPK5RwV3d15RwOpCombineType:near
extern _Z20RwFrameUpdateObjectsP7RwFrame:near
extern _Z29GetAnimHierarchyFromSkinClumpP7RpClump:near
extern _Z30RpHAnimHierarchyGetMatrixArrayP16RpHAnimHierarchy:near
extern _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea:near
extern _ZN18CVisibilityPlugins18ms_weaponPedsForPCE:byte
extern _ZN4CPed14GetWeaponSkillEv:near
extern _ZN4CPed16SetGunFlashAlphaEb:near
extern _ZN4CPed18ResetGunFlashAlphaEv:near
extern unk_8d2338:byte
extern unk_8d6098:byte
extern unk_8d60a4:byte
extern unk_8d60b0:byte
extern unk_c88234:byte
public _ZN18CVisibilityPlugins21RenderWeaponPedsForPCEv
public loc_732f9e
public loc_732fa2
public loc_73301c
public loc_73301e
public loc_73306d
public loc_733121
public loc_733135
public loc_73313c
public loc_73314d
.text segment byte public use32 'CODE'
_ZN18CVisibilityPlugins21RenderWeaponPedsForPCEv:
sub esp, 0Ch
mov eax, dword ptr ds:[_RwEngineInstance]
push esi
mov esi, dword ptr ds:[unk_c88234]
push 1
push 6
mov dword ptr [esp + 0Ch], esi
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 1
push 8
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 1
push 0Eh
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 5
push 0Ah
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 6
push 0Bh
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 014h
push 01Eh
call dword ptr [edx + 020h]
add esp, 030h
cmp esi, offset _ZN18CVisibilityPlugins18ms_weaponPedsForPCE
je near ptr loc_73314d
push ebx
push ebp
push edi
jmp short loc_732fa2
loc_732f9e:
mov esi, dword ptr [esp + 010h]
loc_732fa2:
mov ebx, dword ptr [esi]
test ebx, ebx
je near ptr loc_733135
mov eax, dword ptr [ebx + 04F4h]
test eax, eax
je near ptr loc_733135
mov eax, dword ptr [ebx]
mov ecx, ebx
call dword ptr [eax + 04Ch]
movsx ecx, byte ptr [ebx + 0718h]
imul ecx, ecx, 01Ch
mov eax, dword ptr [ecx + ebx*1 + 05A0h]
xor edx, edx
cmp eax, 02Eh
mov eax, dword ptr [ebx + 018h]
setne dl
push eax
dec edx
and edx, 0FFFFFFEBh
add edx, 018h
mov edi, edx
call near ptr _Z29GetAnimHierarchyFromSkinClumpP7RpClump
mov ebp, eax
push edi
push ebp
mov dword ptr [esp + 024h], ebp
call near ptr _Z17RpHAnimIDGetIndexP16RpHAnimHierarchyi
mov esi, eax
push ebp
shl esi, 6
call near ptr _Z30RpHAnimHierarchyGetMatrixArrayP16RpHAnimHierarchy
add esp, 010h
add esi, eax
test edi, edi
jne short loc_73301e
mov eax, dword ptr [ebx + 018h]
test eax, eax
je short loc_73301c
mov esi, dword ptr [eax + 4]
add esi, 010h
jmp short loc_73301e
loc_73301c:
xor esi, esi
loc_73301e:
mov ecx, dword ptr [ebx + 04F4h]
mov ebp, dword ptr [ecx + 4]
mov dword ptr [esp + 014h], ebp
add ebp, 010h
mov ecx, 010h
mov edi, ebp
rep movsd
movsx edx, byte ptr [ebx + 0718h]
imul edx, edx, 01Ch
cmp dword ptr [edx + ebx*1 + 05A0h], 02Eh
jne short loc_73306d
push 1
push offset unk_8d60b0
push ebp
call near ptr _Z17RwMatrixTranslateP11RwMatrixTagPK5RwV3d15RwOpCombineType
push 1
push 042B40000h
push offset unk_8d2338
push ebp
call near ptr _Z14RwMatrixRotateP11RwMatrixTagPK5RwV3df15RwOpCombineType
add esp, 01Ch
loc_73306d:
push 0
mov ecx, ebx
call near ptr _ZN4CPed16SetGunFlashAlphaEb
mov eax, dword ptr [esp + 014h]
push eax
call near ptr _Z20RwFrameUpdateObjectsP7RwFrame
mov ecx, dword ptr [ebx + 04F4h]
push ecx
call near ptr _Z13RpClumpRenderP7RpClump
movsx edx, byte ptr [ebx + 0718h]
imul edx, edx, 01Ch
mov esi, dword ptr [edx + ebx*1 + 05A0h]
add esp, 8
mov ecx, ebx
call near ptr _ZN4CPed14GetWeaponSkillEv
push eax
push esi
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov eax, dword ptr [eax + 018h]
shr eax, 0Bh
add esp, 8
test al, 1
je short loc_733121
mov edi, dword ptr [esp + 018h]
push 022h
push edi
call near ptr _Z17RpHAnimIDGetIndexP16RpHAnimHierarchyi
mov esi, eax
push edi
shl esi, 6
call near ptr _Z30RpHAnimHierarchyGetMatrixArrayP16RpHAnimHierarchy
push 1
push 043340000h
add esi, eax
push offset unk_8d60a4
mov ecx, 010h
mov edi, ebp
push ebp
rep movsd
call near ptr _Z14RwMatrixRotateP11RwMatrixTagPK5RwV3df15RwOpCombineType
push 1
push offset unk_8d6098
push ebp
call near ptr _Z17RwMatrixTranslateP11RwMatrixTagPK5RwV3d15RwOpCombineType
add esp, 028h
push 1
mov ecx, ebx
call near ptr _ZN4CPed16SetGunFlashAlphaEb
mov ecx, dword ptr [esp + 014h]
push ecx
call near ptr _Z20RwFrameUpdateObjectsP7RwFrame
mov edx, dword ptr [ebx + 04F4h]
push edx
call near ptr _Z13RpClumpRenderP7RpClump
add esp, 8
loc_733121:
mov ecx, ebx
call near ptr _ZN4CPed18ResetGunFlashAlphaEv
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [eax + 4]
mov dword ptr [esp + 010h], ecx
jmp short loc_73313c
loc_733135:
mov edx, dword ptr [esi + 4]
mov dword ptr [esp + 010h], edx
loc_73313c:
cmp dword ptr [esp + 010h], offset _ZN18CVisibilityPlugins18ms_weaponPedsForPCE
jne near ptr loc_732f9e
pop edi
pop ebp
pop ebx
loc_73314d:
pop esi
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
