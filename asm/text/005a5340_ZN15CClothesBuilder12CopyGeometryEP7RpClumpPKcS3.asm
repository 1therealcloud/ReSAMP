.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern RpSkinGeometryGetSkin:near
extern RpSkinGetVertexBoneWeights:near
extern _RpGeometryLock:near
extern _RpSkinGetVertexBoneIndices:near
extern _Z16RpGeometryUnlockP10RpGeometry:near
extern _Z17_rpGeometryAddRefP10RpGeometry:near
extern _Z20FindAtomicFromNameCBP8RpAtomicPv:near
extern _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_:near
public _ZN15CClothesBuilder12CopyGeometryEP7RpClumpPKcS3_
public loc_5a53a0
public loc_5a5423
public loc_5a54f6
public loc_5a5501
public loc_5a5570
public loc_5a5586
.text segment byte public use32 'CODE'
_ZN15CClothesBuilder12CopyGeometryEP7RpClumpPKcS3_:
sub esp, 038h
mov eax, dword ptr [esp + 040h]
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 048h]
push edi
lea ecx, [esp + 038h]
push ecx
push offset _Z20FindAtomicFromNameCBP8RpAtomicPv
xor ebp, ebp
push esi
mov dword ptr [esp + 048h], ebp
mov dword ptr [esp + 044h], eax
call near ptr _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_
mov edx, dword ptr [esp + 048h]
mov eax, dword ptr [esp + 060h]
lea ecx, [esp + 044h]
push ecx
push offset _Z20FindAtomicFromNameCBP8RpAtomicPv
push esi
mov dword ptr [esp + 058h], edx
mov dword ptr [esp + 054h], ebp
mov dword ptr [esp + 050h], eax
call near ptr _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_
mov edx, dword ptr [esp + 054h]
add esp, 018h
mov dword ptr [esp + 044h], edx
xor esi, esi
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_5a53a0:
mov eax, dword ptr [esp + esi*1 + 040h]
mov eax, dword ptr [eax + 018h]
mov edi, dword ptr [eax + 05Ch]
push eax
mov dword ptr [esp + esi*1 + 02Ch], eax
call near ptr RpSkinGeometryGetSkin
mov ecx, dword ptr [edi + 014h]
mov edx, dword ptr [edi + 018h]
mov ebx, eax
mov eax, dword ptr [esp + esi*1 + 02Ch]
mov dword ptr [esp + esi*1 + 024h], ecx
mov ecx, dword ptr [eax + 034h]
push ebx
mov dword ptr [esp + esi*1 + 018h], edx
mov dword ptr [esp + esi*1 + 020h], ecx
call near ptr _RpSkinGetVertexBoneIndices
push ebx
mov dword ptr [esp + esi*1 + 03Ch], eax
call near ptr RpSkinGetVertexBoneWeights
mov dword ptr [esp + esi*1 + 044h], eax
add esi, 4
add esp, 0Ch
cmp esi, 8
jl short loc_5a53a0
mov ebx, dword ptr [esp + 028h]
push 0FFFh
push ebx
call near ptr _RpGeometryLock
mov eax, dword ptr [ebx + 014h]
add esp, 8
cmp eax, ebp
mov dword ptr [esp + 050h], ebp
jle near ptr loc_5a54f6
mov ebp, dword ptr [esp + 020h]
mov ecx, dword ptr [esp + 034h]
mov eax, dword ptr [esp + 030h]
mov edi, dword ptr [esp + 03Ch]
mov esi, dword ptr [esp + 038h]
loc_5a5423:
mov edx, dword ptr [esp + 024h]
mov ebx, dword ptr [edx]
mov dword ptr [ebp], ebx
mov ebx, dword ptr [edx + 4]
mov dword ptr [ebp + 4], ebx
mov edx, dword ptr [edx + 8]
mov dword ptr [ebp + 8], edx
mov edx, dword ptr [esp + 014h]
mov ebx, dword ptr [edx]
mov edx, dword ptr [esp + 010h]
mov dword ptr [edx], ebx
mov ebx, dword ptr [esp + 014h]
mov ebx, dword ptr [ebx + 4]
mov dword ptr [edx + 4], ebx
mov ebx, dword ptr [esp + 014h]
mov ebx, dword ptr [ebx + 8]
mov dword ptr [edx + 8], ebx
mov edx, dword ptr [esp + 01Ch]
mov ebx, dword ptr [edx]
mov edx, dword ptr [esp + 018h]
mov dword ptr [edx], ebx
mov ebx, dword ptr [esp + 01Ch]
mov ebx, dword ptr [ebx + 4]
mov dword ptr [edx + 4], ebx
mov bl, byte ptr [ecx]
mov byte ptr [eax], bl
mov ebx, dword ptr [edi]
mov dword ptr [esi], ebx
mov bl, byte ptr [ecx + 1]
mov byte ptr [eax + 1], bl
mov ebx, dword ptr [edi + 4]
mov dword ptr [esi + 4], ebx
mov bl, byte ptr [ecx + 2]
mov byte ptr [eax + 2], bl
mov ebx, dword ptr [edi + 8]
mov dword ptr [esi + 8], ebx
mov bl, byte ptr [ecx + 3]
mov byte ptr [eax + 3], bl
mov ebx, dword ptr [edi + 0Ch]
mov dword ptr [esi + 0Ch], ebx
add dword ptr [esp + 024h], 0Ch
mov ebx, dword ptr [esp + 010h]
add edx, 8
add ebx, 0Ch
mov dword ptr [esp + 018h], edx
mov edx, dword ptr [esp + 01Ch]
mov dword ptr [esp + 010h], ebx
mov ebx, dword ptr [esp + 014h]
add edx, 8
add ebx, 0Ch
mov dword ptr [esp + 01Ch], edx
mov edx, dword ptr [esp + 050h]
add ebp, 0Ch
add eax, 4
add ecx, 4
add esi, 010h
add edi, 010h
mov dword ptr [esp + 014h], ebx
mov ebx, dword ptr [esp + 028h]
inc edx
cmp edx, dword ptr [ebx + 014h]
mov dword ptr [esp + 050h], edx
jl near ptr loc_5a5423
mov dword ptr [esp + 03Ch], edi
mov dword ptr [esp + 034h], ecx
xor ebp, ebp
loc_5a54f6:
push ebx
call near ptr _Z16RpGeometryUnlockP10RpGeometry
add esp, 4
xor esi, esi
loc_5a5501:
mov eax, dword ptr [esp + esi*1 + 040h]
mov eax, dword ptr [eax + 018h]
mov edi, dword ptr [eax + 05Ch]
push eax
mov dword ptr [esp + esi*1 + 02Ch], eax
call near ptr RpSkinGeometryGetSkin
mov ecx, dword ptr [edi + 014h]
mov edx, dword ptr [edi + 018h]
mov ebx, eax
mov eax, dword ptr [esp + esi*1 + 02Ch]
mov dword ptr [esp + esi*1 + 024h], ecx
mov ecx, dword ptr [eax + 034h]
push ebx
mov dword ptr [esp + esi*1 + 018h], edx
mov dword ptr [esp + esi*1 + 020h], ecx
call near ptr _RpSkinGetVertexBoneIndices
push ebx
mov dword ptr [esp + esi*1 + 03Ch], eax
call near ptr RpSkinGetVertexBoneWeights
mov dword ptr [esp + esi*1 + 044h], eax
add esi, 4
add esp, 0Ch
cmp esi, 8
jl short loc_5a5501
mov esi, dword ptr [esp + 028h]
mov ebx, dword ptr [esi + 014h]
cmp ebx, ebp
jle short loc_5a5586
mov eax, dword ptr [esp + 024h]
mov ecx, dword ptr [esp + 014h]
mov edx, dword ptr [esp + 01Ch]
mov esi, dword ptr [esp + 034h]
mov edi, dword ptr [esp + 03Ch]
mov edi, edi
loc_5a5570:
add eax, 0Ch
add ecx, 0Ch
add edx, 8
add esi, 4
add edi, 010h
dec ebx
jne short loc_5a5570
mov esi, dword ptr [esp + 028h]
loc_5a5586:
push esi
call near ptr _Z17_rpGeometryAddRefP10RpGeometry
add esp, 4
pop edi
mov eax, esi
pop esi
pop ebp
pop ebx
add esp, 038h
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
