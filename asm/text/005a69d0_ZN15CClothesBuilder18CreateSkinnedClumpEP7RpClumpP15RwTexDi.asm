.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern RpSkinAtomicGetHAnimHierarchy:near
extern RpSkinGeometryGetSkin:near
extern _RpAtomicSetGeometry:near
extern _RpGeometryDestroy:near
extern _RpHAnimFrameSetHierarchy:near
extern _RpHAnimHierarchyCreateFromHierarchy:near
extern _RpMaterialCreate:near
extern _RpSkinAtomicSetHAnimHierarchy:near
extern _RpSkinAtomicSetType:near
extern _RpSkinCreate:near
extern _RpSkinGeometrySetSkin:near
extern _RpSkinGetNumBones:near
extern _RpSkinGetSkinToBoneMatrices:near
extern _RwTexDictionaryFindNamedTexture:near
extern _Z13RpClumpCreatev:near
extern _Z13RwFrameCreatev:near
extern _Z14GetFirstAtomicP7RpClump:near
extern _Z14RpAtomicCreatev:near
extern _Z15RwFrameAddChildP7RwFrameS0_:near
extern _Z16RpAtomicSetFrameP8RpAtomicP7RwFrame:near
extern _Z16RpClumpAddAtomicP7RpClumpP8RpAtomic:near
extern _Z17RpMaterialDestroyP10RpMaterial:near
extern _Z20RpMaterialSetTextureP10RpMaterialP9RwTexture:near
extern _Z25RwTexDictionarySetCurrentP15RwTexDictionary:near
extern _Z29RwTexDictionaryForAllTexturesPK15RwTexDictionaryPFP9RwTextureS3_PvES4_:near
extern _ZN10CDirectory11ReadDirFileEPKc:near
extern _ZN10CDirectory4InitEiPv:near
extern _ZN15CClothesBuilder17ConstructTexturesEP15RwTexDictionaryPjfff:near
extern _ZN15CClothesBuilder21PreprocessClothesDescER15CPedClothesDescb:near
extern _ZN15CClothesBuilder22ConstructGeometryArrayEPP10RpGeometryPjfff:near
extern _ZN15CPedClothesDesc8SetModelEPKci:near
extern _ZN15CPedClothesDescC2Ev:near
extern _ZdlPv:near
extern _playerImg:byte
extern _playerImgEntries:byte
extern aModelsPlayer_i:byte
extern gta_destroyTextureCB:near
extern name_:byte
extern sub_5a42b0:near
extern sub_5a6530:near
extern unk_8d0a38:byte
extern unk_8d0a3c:byte
extern unk_8d0a40:byte
extern unk_8d0a44:byte
extern unk_8d0a48:byte
extern unk_8d0aa4:byte
extern unk_8d0aa5:byte
extern unk_8d0aa6:byte
extern unk_bc1288:byte
public _ZN15CClothesBuilder18CreateSkinnedClumpEP7RpClumpP15RwTexDictionaryR15CPedClothesDescPKS4_b
public loc_5a6a21
public loc_5a6a38
public loc_5a6a4f
public loc_5a6a65
public loc_5a6a7c
public loc_5a6aa6
public loc_5a6af5
public loc_5a6b2c
public loc_5a6b30
public loc_5a6b84
public loc_5a6bb8
public loc_5a6bc7
public loc_5a6bd0
public loc_5a6be2
public loc_5a6bea
public loc_5a6bf0
public loc_5a6c02
public loc_5a6c09
public loc_5a6c38
public loc_5a6c40
public loc_5a6d70
public loc_5a6d81
public loc_5a6d92
.text segment byte public use32 'CODE'
_ZN15CClothesBuilder18CreateSkinnedClumpEP7RpClumpP15RwTexDictionaryR15CPedClothesDescPKS4_b:
sub esp, 0D4h
push ebx
push ebp
push esi
push edi
lea ecx, [esp + 06Ch]
call near ptr _ZN15CPedClothesDescC2Ev
push offset _playerImgEntries
push 0226h
mov ecx, offset _playerImg
call near ptr _ZN10CDirectory4InitEiPv
push offset aModelsPlayer_i
mov ecx, offset _playerImg
call near ptr _ZN10CDirectory11ReadDirFileEPKc
mov esi, dword ptr [esp + 0F0h]
cmp dword ptr [esi], 0
jne short loc_5a6a21
mov eax, dword ptr ds:[unk_8d0a38]
push 0
push eax
mov ecx, esi
call near ptr _ZN15CPedClothesDesc8SetModelEPKci
loc_5a6a21:
mov eax, dword ptr [esi + 4]
test eax, eax
jne short loc_5a6a38
mov ecx, dword ptr ds:[unk_8d0a3c]
push 1
push ecx
mov ecx, esi
call near ptr _ZN15CPedClothesDesc8SetModelEPKci
loc_5a6a38:
mov eax, dword ptr [esi + 8]
test eax, eax
jne short loc_5a6a4f
mov edx, dword ptr ds:[unk_8d0a40]
push 2
push edx
mov ecx, esi
call near ptr _ZN15CPedClothesDesc8SetModelEPKci
loc_5a6a4f:
mov eax, dword ptr [esi + 0Ch]
test eax, eax
jne short loc_5a6a65
mov eax, dword ptr ds:[unk_8d0a44]
push 3
push eax
mov ecx, esi
call near ptr _ZN15CPedClothesDesc8SetModelEPKci
loc_5a6a65:
mov eax, dword ptr [esi + 010h]
test eax, eax
jne short loc_5a6a7c
mov ecx, dword ptr ds:[unk_8d0a48]
push 4
push ecx
mov ecx, esi
call near ptr _ZN15CPedClothesDesc8SetModelEPKci
loc_5a6a7c:
mov edx, dword ptr [esp + 0F4h]
test edx, edx
mov dword ptr ds:[unk_bc1288], edx
jne near ptr loc_5a6b84
mov byte ptr ds:[unk_8d0aa4], 1
mov byte ptr ds:[unk_8d0aa5], 1
mov byte ptr ds:[unk_8d0aa6], 1
loc_5a6aa6:
mov eax, dword ptr [esp + 0F8h]
mov ecx, 01Eh
lea edi, [esp + 06Ch]
rep movsd
push eax
lea ecx, [esp + 070h]
push ecx
call near ptr _ZN15CClothesBuilder21PreprocessClothesDescER15CPedClothesDescb
add esp, 8
lea edi, [esp + 010h]
lea esi, [esp + 014h]
lea ebx, [esp + 018h]
lea eax, [esp + 06Ch]
call near ptr sub_5a42b0
mov al, byte ptr ds:[unk_8d0aa6]
test al, al
mov ebp, dword ptr [esp + 010h]
mov ebx, dword ptr [esp + 014h]
jne short loc_5a6af5
mov al, byte ptr ds:[unk_8d0aa4]
test al, al
je short loc_5a6b2c
loc_5a6af5:
mov al, byte ptr [esp + 0F8h]
test al, al
jne short loc_5a6b2c
mov esi, dword ptr [esp + 0ECh]
push 0
push offset gta_destroyTextureCB
push esi
call near ptr _Z29RwTexDictionaryForAllTexturesPK15RwTexDictionaryPFP9RwTextureS3_PvES4_
mov edx, dword ptr [esp + 024h]
push ebp
push ebx
push edx
lea eax, [esp + 0ACh]
push eax
push esi
call near ptr _ZN15CClothesBuilder17ConstructTexturesEP15RwTexDictionaryPjfff
add esp, 020h
loc_5a6b2c:
xor esi, esi
mov edi, edi
loc_5a6b30:
mov ecx, dword ptr [esi + name_]
mov edx, dword ptr [esp + 0ECh]
push ecx
push edx
call near ptr _RwTexDictionaryFindNamedTexture
mov edi, eax
add esp, 8
test edi, edi
je near ptr loc_5a6c38
mov byte ptr [esp + 010h], 0FFh
mov byte ptr [esp + 011h], 0FFh
mov byte ptr [esp + 012h], 0FFh
mov byte ptr [esp + 013h], 0FFh
call near ptr _RpMaterialCreate
mov ecx, dword ptr [esp + 010h]
push edi
push eax
mov dword ptr [esp + esi*1 + 024h], eax
mov dword ptr [eax + 4], ecx
call near ptr _Z20RpMaterialSetTextureP10RpMaterialP9RwTexture
add esp, 8
jmp near ptr loc_5a6c40
loc_5a6b84:
xor bl, bl
mov byte ptr ds:[unk_8d0aa5], bl
mov byte ptr ds:[unk_8d0aa6], bl
fld dword ptr [esi + 070h]
fld dword ptr [edx + 070h]
fcompp
fnstsw ax
test ah, 044h
jp short loc_5a6bb8
fld dword ptr [esi + 074h]
fld dword ptr [edx + 074h]
fcompp
fnstsw ax
test ah, 044h
jp short loc_5a6bb8
mov byte ptr ds:[unk_8d0aa4], bl
jmp short loc_5a6bc7
loc_5a6bb8:
mov bl, 1
mov byte ptr ds:[unk_8d0aa4], 1
mov byte ptr ds:[unk_8d0aa5], bl
loc_5a6bc7:
mov edi, esi
xor ecx, ecx
mov eax, edx
sub edi, edx
nop
loc_5a6bd0:
mov ebp, dword ptr [edi + eax*1]
cmp ebp, dword ptr [eax]
jne short loc_5a6be2
inc ecx
add eax, 4
cmp ecx, 0Ah
jl short loc_5a6bd0
jmp short loc_5a6bea
loc_5a6be2:
mov bl, 1
mov byte ptr ds:[unk_8d0aa5], bl
loc_5a6bea:
xor ecx, ecx
lea eax, [edx + 028h]
nop
loc_5a6bf0:
mov edx, dword ptr [eax + edi*1]
cmp edx, dword ptr [eax]
jne short loc_5a6c02
inc ecx
add eax, 4
cmp ecx, 012h
jl short loc_5a6bf0
jmp short loc_5a6c09
loc_5a6c02:
mov byte ptr ds:[unk_8d0aa6], 1
loc_5a6c09:
mov al, byte ptr ds:[unk_8d0aa4]
test al, al
jne near ptr loc_5a6aa6
test bl, bl
jne near ptr loc_5a6aa6
mov al, byte ptr ds:[unk_8d0aa6]
test al, al
jne near ptr loc_5a6aa6
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
add esp, 0D4h
ret
loc_5a6c38:
mov dword ptr [esp + esi*1 + 01Ch], 0
loc_5a6c40:
add esi, 4
cmp esi, 028h
jl near ptr loc_5a6b30
mov edx, dword ptr [esp + 018h]
push ebp
push ebx
push edx
lea eax, [esp + 078h]
push eax
lea ecx, [esp + 054h]
push ecx
call near ptr _ZN15CClothesBuilder22ConstructGeometryArrayEPP10RpGeometryPjfff
mov edx, dword ptr [esp + 0FCh]
push edx
call near ptr _Z14GetFirstAtomicP7RpClump
mov esi, eax
mov eax, dword ptr [esi + 018h]
push eax
call near ptr RpSkinGeometryGetSkin
push esi
mov ebp, eax
call near ptr RpSkinAtomicGetHAnimHierarchy
mov edi, eax
lea eax, [esp + 03Ch]
push eax
lea ecx, [esp + 068h]
push ecx
push 0Ah
lea edx, [esp + 03Ch]
push edx
lea eax, [esp + 048h]
push eax
lea ecx, [esp + 048h]
push ecx
push edi
call near ptr sub_5a6530
mov esi, dword ptr [esp + 050h]
mov ebx, dword ptr [esi + 014h]
push ebp
call near ptr _RpSkinGetNumBones
add esp, 040h
push ebp
mov dword ptr [esp + 018h], eax
call near ptr _RpSkinGetSkinToBoneMatrices
mov ebp, dword ptr [esp + 014h]
mov edx, dword ptr [esp + 01Ch]
push eax
mov eax, dword ptr [esp + 01Ch]
push ebp
push edx
push eax
push ebx
call near ptr _RpSkinCreate
push eax
push esi
call near ptr _RpSkinGeometrySetSkin
mov ecx, dword ptr [esp + 038h]
push ecx
call near ptr _ZdlPv
push ebp
call near ptr _ZdlPv
mov edx, dword ptr [edi + 020h]
mov eax, dword ptr [edx + 020h]
mov ecx, dword ptr [edi]
push eax
push ecx
push edi
call near ptr _RpHAnimHierarchyCreateFromHierarchy
mov ebx, eax
call near ptr _Z13RwFrameCreatev
mov ebp, eax
push ebx
push ebp
call near ptr _RpHAnimFrameSetHierarchy
call near ptr _Z14RpAtomicCreatev
push 0
mov edi, eax
push esi
push edi
call near ptr _RpAtomicSetGeometry
add esp, 048h
push ebx
push edi
call near ptr _RpSkinAtomicSetHAnimHierarchy
push ebp
push edi
call near ptr _Z16RpAtomicSetFrameP8RpAtomicP7RwFrame
push 1
push edi
call near ptr _RpSkinAtomicSetType
call near ptr _Z13RwFrameCreatev
mov ebx, eax
push ebp
push ebx
call near ptr _Z15RwFrameAddChildP7RwFrameS0_
call near ptr _Z13RpClumpCreatev
mov ebp, eax
push edi
push ebp
mov dword ptr [ebp + 4], ebx
call near ptr _Z16RpClumpAddAtomicP7RpClumpP8RpAtomic
push esi
call near ptr _RpGeometryDestroy
or dword ptr [esi + 8], 2
mov edx, dword ptr [esp + 0118h]
push edx
call near ptr _Z25RwTexDictionarySetCurrentP15RwTexDictionary
add esp, 030h
xor esi, esi
loc_5a6d70:
mov eax, dword ptr [esp + esi*1 + 044h]
test eax, eax
je short loc_5a6d81
push eax
call near ptr _RpGeometryDestroy
add esp, 4
loc_5a6d81:
mov eax, dword ptr [esp + esi*1 + 01Ch]
test eax, eax
je short loc_5a6d92
push eax
call near ptr _Z17RpMaterialDestroyP10RpMaterial
add esp, 4
loc_5a6d92:
add esi, 4
cmp esi, 028h
jl short loc_5a6d70
pop edi
pop esi
mov eax, ebp
pop ebp
pop ebx
add esp, 0D4h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
