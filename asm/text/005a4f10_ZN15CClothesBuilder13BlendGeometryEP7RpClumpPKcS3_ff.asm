.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern RpSkinGeometryGetSkin:near
extern RpSkinGetVertexBoneWeights:near
extern _RpGeometryLock:near
extern _RpSkinGetVertexBoneIndices:near
extern _RwV3dNormalize:near
extern _Z16RpGeometryUnlockP10RpGeometry:near
extern _Z17_rpGeometryAddRefP10RpGeometry:near
extern _Z20FindAtomicFromNameCBP8RpAtomicPv:near
extern _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_:near
extern fOne:byte
extern fZero:byte
extern sub_5a4840:near
public _ZN15CClothesBuilder13BlendGeometryEP7RpClumpPKcS3_ff
public loc_5a4f70
public loc_5a4ff0
public loc_5a52b2
public loc_5a5318
.text segment byte public use32 'CODE'
_ZN15CClothesBuilder13BlendGeometryEP7RpClumpPKcS3_ff:
sub esp, 060h
mov eax, dword ptr [esp + 068h]
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 070h]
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
mov eax, dword ptr [esp + 088h]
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
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5a4f70:
mov eax, dword ptr [esp + esi*1 + 040h]
mov eax, dword ptr [eax + 018h]
mov edi, dword ptr [eax + 05Ch]
push eax
mov dword ptr [esp + esi*1 + 03Ch], eax
call near ptr RpSkinGeometryGetSkin
mov ecx, dword ptr [edi + 014h]
mov edx, dword ptr [edi + 018h]
mov ebx, eax
mov eax, dword ptr [esp + esi*1 + 03Ch]
mov dword ptr [esp + esi*1 + 02Ch], ecx
mov ecx, dword ptr [eax + 034h]
push ebx
mov dword ptr [esp + esi*1 + 038h], edx
mov dword ptr [esp + esi*1 + 028h], ecx
call near ptr _RpSkinGetVertexBoneIndices
push ebx
mov dword ptr [esp + esi*1 + 01Ch], eax
call near ptr RpSkinGetVertexBoneWeights
mov dword ptr [esp + esi*1 + 024h], eax
add esi, 4
add esp, 0Ch
cmp esi, 8
jl short loc_5a4f70
mov esi, dword ptr [esp + 038h]
push 0FFFh
push esi
call near ptr _RpGeometryLock
mov eax, dword ptr [esi + 014h]
add esp, 8
cmp eax, ebp
mov dword ptr [esp + 078h], ebp
jle near ptr loc_5a5318
mov ebp, dword ptr [esp + 028h]
mov edi, dword ptr [esp + 030h]
mov ebx, dword ptr [esp + 010h]
mov esi, dword ptr [esp + 018h]
nop
loc_5a4ff0:
mov eax, dword ptr [esp + 02Ch]
fld dword ptr [esp + 084h]
fmul dword ptr [eax]
push edi
fld dword ptr [esp + 084h]
push edi
fmul dword ptr [ebp]
faddp st(1), st(0)
fstp dword ptr [ebp]
fld dword ptr [esp + 08Ch]
fmul dword ptr [eax + 4]
fld dword ptr [esp + 088h]
fmul dword ptr [ebp + 4]
faddp st(1), st(0)
fstp dword ptr [ebp + 4]
fld dword ptr [esp + 08Ch]
fmul dword ptr [eax + 8]
mov eax, dword ptr [esp + 03Ch]
fld dword ptr [esp + 088h]
fmul dword ptr [ebp + 8]
faddp st(1), st(0)
fstp dword ptr [ebp + 8]
fld dword ptr [esp + 08Ch]
fmul dword ptr [eax]
fld dword ptr [esp + 088h]
fmul dword ptr [edi]
faddp st(1), st(0)
fstp dword ptr [edi]
fld dword ptr [esp + 08Ch]
fmul dword ptr [eax + 4]
fld dword ptr [esp + 088h]
fmul dword ptr [edi + 4]
faddp st(1), st(0)
fstp dword ptr [edi + 4]
fld dword ptr [esp + 08Ch]
fmul dword ptr [eax + 8]
fld dword ptr [esp + 088h]
fmul dword ptr [edi + 8]
faddp st(1), st(0)
fstp dword ptr [edi + 8]
call near ptr _RwV3dNormalize
mov eax, dword ptr [esp + 028h]
fstp st(0)
fld dword ptr [esp + 088h]
mov ecx, dword ptr [esp + 02Ch]
fmul dword ptr [eax]
add esp, 8
fld dword ptr [esp + 084h]
mov dword ptr [esp + 04Ch], 0
fmul dword ptr [ecx]
mov dword ptr [esp + 050h], 0
mov dword ptr [esp + 054h], 0
mov dword ptr [esp + 058h], 0
faddp st(1), st(0)
mov dword ptr [esp + 05Ch], 0
fstp dword ptr [eax]
fld dword ptr [esp + 084h]
fmul dword ptr [ecx + 4]
fld dword ptr [esp + 080h]
fmul dword ptr [eax + 4]
faddp st(1), st(0)
fstp dword ptr [eax + 4]
movzx edx, byte ptr [ebx]
fld dword ptr [esp + 080h]
push edx
fmul dword ptr [esi]
push ecx
lea eax, [esp + 048h]
lea ecx, [esp + 054h]
fstp dword ptr [esp]
push eax
push ecx
call near ptr sub_5a4840
movzx edx, byte ptr [ebx + 1]
fld dword ptr [esp + 090h]
fmul dword ptr [esi + 4]
add esp, 010h
push edx
push ecx
lea eax, [esp + 048h]
fstp dword ptr [esp]
push eax
lea ecx, [esp + 058h]
push ecx
call near ptr sub_5a4840
fld dword ptr [esp + 090h]
movzx edx, byte ptr [ebx + 2]
fmul dword ptr [esi + 8]
add esp, 010h
push edx
push ecx
lea eax, [esp + 048h]
lea ecx, [esp + 054h]
fstp dword ptr [esp]
push eax
push ecx
call near ptr sub_5a4840
movzx edx, byte ptr [ebx + 3]
fld dword ptr [esp + 090h]
fmul dword ptr [esi + 0Ch]
add esp, 010h
push edx
push ecx
lea eax, [esp + 048h]
lea ecx, [esp + 054h]
fstp dword ptr [esp]
push eax
push ecx
call near ptr sub_5a4840
mov edx, dword ptr [esp + 024h]
movzx eax, byte ptr [edx]
fld dword ptr [esp + 094h]
mov ecx, dword ptr [esp + 02Ch]
add esp, 010h
push eax
fmul dword ptr [ecx]
push ecx
lea edx, [esp + 048h]
lea eax, [esp + 054h]
fstp dword ptr [esp]
push edx
push eax
call near ptr sub_5a4840
mov ecx, dword ptr [esp + 024h]
movzx edx, byte ptr [ecx + 1]
fld dword ptr [esp + 094h]
mov eax, dword ptr [esp + 02Ch]
add esp, 010h
push edx
fmul dword ptr [eax + 4]
push ecx
lea ecx, [esp + 048h]
lea edx, [esp + 054h]
fstp dword ptr [esp]
push ecx
push edx
call near ptr sub_5a4840
mov eax, dword ptr [esp + 024h]
movzx ecx, byte ptr [eax + 2]
fld dword ptr [esp + 094h]
mov edx, dword ptr [esp + 02Ch]
add esp, 010h
push ecx
fmul dword ptr [edx + 8]
push ecx
lea eax, [esp + 048h]
lea ecx, [esp + 054h]
fstp dword ptr [esp]
push eax
push ecx
call near ptr sub_5a4840
mov edx, dword ptr [esp + 024h]
movzx eax, byte ptr [edx + 3]
fld dword ptr [esp + 094h]
mov ecx, dword ptr [esp + 02Ch]
add esp, 010h
push eax
fmul dword ptr [ecx + 0Ch]
push ecx
lea edx, [esp + 048h]
fstp dword ptr [esp]
push edx
lea eax, [esp + 058h]
push eax
call near ptr sub_5a4840
fld dword ptr [esp + 06Ch]
mov cl, byte ptr [esp + 050h]
fcomp dword ptr ds:[fZero]
mov edx, dword ptr [esp + 05Ch]
mov al, byte ptr [esp + 051h]
mov byte ptr [ebx], cl
mov ecx, dword ptr [esp + 060h]
mov dword ptr [esi], edx
mov dl, byte ptr [esp + 052h]
mov byte ptr [ebx + 1], al
mov eax, dword ptr [esp + 064h]
mov dword ptr [esi + 4], ecx
mov cl, byte ptr [esp + 053h]
mov byte ptr [ebx + 2], dl
mov edx, dword ptr [esp + 068h]
mov dword ptr [esi + 8], eax
fnstsw ax
add esp, 010h
test ah, 044h
mov byte ptr [ebx + 3], cl
mov dword ptr [esi + 0Ch], edx
jnp short loc_5a52b2
fld dword ptr [esp + 058h]
fadd dword ptr [esp + 054h]
fadd dword ptr [esp + 050h]
fadd dword ptr [esp + 04Ch]
fdivr dword ptr ds:[fOne]
fld st(0)
fmul dword ptr [esi]
fstp dword ptr [esi]
fld st(0)
fmul dword ptr [esi + 4]
fstp dword ptr [esi + 4]
fld st(0)
fmul dword ptr [esi + 8]
fstp dword ptr [esi + 8]
fmul dword ptr [esi + 0Ch]
fstp dword ptr [esi + 0Ch]
loc_5a52b2:
mov ecx, dword ptr [esp + 02Ch]
mov edx, dword ptr [esp + 020h]
mov eax, 0Ch
add ecx, eax
mov dword ptr [esp + 02Ch], ecx
add dword ptr [esp + 034h], eax
mov ecx, dword ptr [esp + 024h]
add ebp, eax
add edi, eax
mov eax, 8
add ecx, eax
add edx, eax
mov eax, dword ptr [esp + 078h]
mov dword ptr [esp + 024h], ecx
mov ecx, dword ptr [esp + 014h]
mov dword ptr [esp + 020h], edx
mov edx, dword ptr [esp + 01Ch]
add ecx, 4
add edx, 010h
mov dword ptr [esp + 014h], ecx
mov ecx, dword ptr [esp + 038h]
add ebx, 4
add esi, 010h
mov dword ptr [esp + 01Ch], edx
mov edx, dword ptr [ecx + 014h]
inc eax
cmp eax, edx
mov dword ptr [esp + 078h], eax
jl near ptr loc_5a4ff0
mov esi, ecx
loc_5a5318:
push esi
call near ptr _Z16RpGeometryUnlockP10RpGeometry
push esi
call near ptr _Z17_rpGeometryAddRefP10RpGeometry
add esp, 8
pop edi
mov eax, esi
pop esi
pop ebp
pop ebx
add esp, 060h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
