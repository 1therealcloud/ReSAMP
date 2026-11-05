.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern RpSkinGeometryGetSkin:near
extern _RpSkinGetNumBones:near
extern _RpSkinGetSkinToBoneMatrices:near
extern _Z14RwMatrixInvertP11RwMatrixTagPKS_:near
extern _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_:near
extern _Z20RwV3dTransformPointsP5RwV3dPKS_iPK11RwMatrixTag:near
extern _Z22GetFirstAtomicCallbackP8RpAtomicPv:near
extern _skinAtomicGetHAnimHierarchCB:near
extern unk_c88258:byte
extern unk_c8825c:byte
extern unk_c88260:byte
extern unk_c88264:byte
extern unk_c88658:byte
public _sub_735140
public loc_7351f8
public loc_735200
public loc_735289
public loc_73529c
public loc_7352a0
public loc_7352c3
public loc_7352c6
.text segment byte public use32 'CODE'
_sub_735140:
mov al, byte ptr ds:[unk_c88658]
sub esp, 0158h
push ebx
xor ebx, ebx
db 03Ah,0C3h ; cmp al, bl
jne near ptr loc_7352c6
push ebp
push esi
push edi
mov edi, dword ptr [esp + 016Ch]
lea eax, [esp + 010h]
push eax
push offset _Z22GetFirstAtomicCallbackP8RpAtomicPv
push edi
mov byte ptr ds:[unk_c88658], 1
mov dword ptr [esp + 01Ch], ebx
call near ptr _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_
mov ecx, dword ptr [esp + 01Ch]
mov edx, dword ptr [ecx + 018h]
push edx
call near ptr RpSkinGeometryGetSkin
mov esi, eax
lea eax, [esp + 02Ch]
push eax
push offset _skinAtomicGetHAnimHierarchCB
push edi
mov dword ptr [esp + 03Ch], esi
mov dword ptr [esp + 038h], ebx
call near ptr _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_
xor ebp, ebp
push esi
mov dword ptr ds:[unk_c8825c], ebp
mov dword ptr ds:[unk_c88260], ebp
mov dword ptr ds:[unk_c88264], ebp
mov dword ptr ds:[unk_c88258], 0FFFFFFFFh
call near ptr _RpSkinGetNumBones
add esp, 020h
cmp eax, 1
mov dword ptr [esp + 024h], eax
mov dword ptr [esp + 018h], 1
jle near ptr loc_7352c3
lea ecx, [esp + 0E8h]
mov ebx, 010h
mov dword ptr [esp + 010h], 040h
mov dword ptr [esp + 014h], ecx
jmp short loc_735200
loc_7351f8:
mov esi, dword ptr [esp + 020h]
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_735200:
push esi
call near ptr _RpSkinGetSkinToBoneMatrices
mov edx, dword ptr [esp + 014h]
lea esi, [edx + eax*1]
mov ecx, 010h
lea edi, [esp + 02Ch]
lea eax, [esp + 02Ch]
rep movsd
push eax
lea ecx, [esp + 070h]
push ecx
call near ptr _Z14RwMatrixInvertP11RwMatrixTagPKS_
mov edx, dword ptr [esp + 02Ch]
push edx
call near ptr _RpSkinGetSkinToBoneMatrices
mov esi, ebp
shl esi, 6
add esi, eax
lea eax, [esp + 0B8h]
push eax
mov ecx, 010h
lea edi, [esp + 0BCh]
rep movsd
push 1
lea ecx, [esp + 0B0h]
push ecx
lea edx, [ebx + unk_c8825c]
push edx
call near ptr _Z20RwV3dTransformPointsP5RwV3dPKS_iPK11RwMatrixTag
mov eax, dword ptr [esp + 03Ch]
mov dword ptr [ebx + unk_c88258], ebp
mov ecx, dword ptr [eax + 010h]
mov eax, dword ptr [ecx + ebx*1 + 8]
add esp, 020h
test al, 2
je short loc_735289
mov ecx, dword ptr [esp + 014h]
add ecx, 4
mov dword ptr [esp + 014h], ecx
mov dword ptr [ecx], ebp
loc_735289:
test al, 1
je short loc_73529c
mov eax, dword ptr [esp + 014h]
mov ebp, dword ptr [eax]
sub eax, 4
mov dword ptr [esp + 014h], eax
jmp short loc_7352a0
loc_73529c:
mov ebp, dword ptr [esp + 018h]
loc_7352a0:
mov eax, dword ptr [esp + 018h]
mov esi, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 024h]
inc eax
add esi, 040h
add ebx, 010h
cmp eax, ecx
mov dword ptr [esp + 018h], eax
mov dword ptr [esp + 010h], esi
jl near ptr loc_7351f8
loc_7352c3:
pop edi
pop esi
pop ebp
loc_7352c6:
pop ebx
add esp, 0158h
ret
db 090h,090h
.text ends
end
