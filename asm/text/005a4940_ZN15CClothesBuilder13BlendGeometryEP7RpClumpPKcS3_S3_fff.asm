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
public _ZN15CClothesBuilder13BlendGeometryEP7RpClumpPKcS3_S3_fff
public loc_5a49d0
public loc_5a4a50
public loc_5a4e4d
public loc_5a4ef1
.text segment byte public use32 'CODE'
_ZN15CClothesBuilder13BlendGeometryEP7RpClumpPKcS3_S3_fff:
sub esp, 080h
mov eax, dword ptr [esp + 088h]
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 090h]
push edi
lea ecx, [esp + 010h]
push ecx
push offset _Z20FindAtomicFromNameCBP8RpAtomicPv
xor ebp, ebp
push esi
mov dword ptr [esp + 020h], ebp
mov dword ptr [esp + 01Ch], eax
call near ptr _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_
mov edx, dword ptr [esp + 020h]
mov eax, dword ptr [esp + 0A8h]
lea ecx, [esp + 01Ch]
push ecx
push offset _Z20FindAtomicFromNameCBP8RpAtomicPv
push esi
mov dword ptr [esp + 030h], edx
mov dword ptr [esp + 02Ch], ebp
mov dword ptr [esp + 028h], eax
call near ptr _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_
mov edx, dword ptr [esp + 02Ch]
mov eax, dword ptr [esp + 0B8h]
lea ecx, [esp + 028h]
push ecx
push offset _Z20FindAtomicFromNameCBP8RpAtomicPv
push esi
mov dword ptr [esp + 040h], edx
mov dword ptr [esp + 038h], ebp
mov dword ptr [esp + 034h], eax
call near ptr _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_
mov edx, dword ptr [esp + 038h]
add esp, 024h
mov dword ptr [esp + 020h], edx
xor esi, esi
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5a49d0:
mov eax, dword ptr [esp + esi*1 + 018h]
mov eax, dword ptr [eax + 018h]
mov edi, dword ptr [eax + 05Ch]
push eax
mov dword ptr [esp + esi*1 + 064h], eax
call near ptr RpSkinGeometryGetSkin
mov ecx, dword ptr [edi + 014h]
mov edx, dword ptr [edi + 018h]
mov ebx, eax
mov eax, dword ptr [esp + esi*1 + 064h]
mov dword ptr [esp + esi*1 + 04Ch], ecx
mov ecx, dword ptr [eax + 034h]
push ebx
mov dword ptr [esp + esi*1 + 05Ch], edx
mov dword ptr [esp + esi*1 + 044h], ecx
call near ptr _RpSkinGetVertexBoneIndices
push ebx
mov dword ptr [esp + esi*1 + 030h], eax
call near ptr RpSkinGetVertexBoneWeights
mov dword ptr [esp + esi*1 + 03Ch], eax
add esi, 4
add esp, 0Ch
cmp esi, 0Ch
jl short loc_5a49d0
mov esi, dword ptr [esp + 060h]
push 0FFFh
push esi
call near ptr _RpGeometryLock
mov eax, dword ptr [esi + 014h]
add esp, 8
cmp eax, ebp
mov dword ptr [esp + 010h], ebp
jle near ptr loc_5a4ef1
mov ebx, dword ptr [esp + 048h]
mov edi, dword ptr [esp + 054h]
mov ebp, dword ptr [esp + 024h]
mov esi, dword ptr [esp + 030h]
nop
loc_5a4a50:
mov eax, dword ptr [esp + 04Ch]
fld dword ptr [esp + 0A8h]
fmul dword ptr [eax]
mov ecx, dword ptr [esp + 050h]
fld dword ptr [esp + 0A4h]
push edi
fmul dword ptr [ebx]
push edi
faddp st(1), st(0)
fld dword ptr [esp + 0B4h]
fmul dword ptr [ecx]
faddp st(1), st(0)
fstp dword ptr [ebx]
fld dword ptr [esp + 0B0h]
fmul dword ptr [eax + 4]
fld dword ptr [esp + 0B4h]
fmul dword ptr [ecx + 4]
faddp st(1), st(0)
fld dword ptr [esp + 0ACh]
fmul dword ptr [ebx + 4]
faddp st(1), st(0)
fstp dword ptr [ebx + 4]
fld dword ptr [esp + 0B0h]
fmul dword ptr [eax + 8]
mov eax, dword ptr [esp + 060h]
fld dword ptr [esp + 0B4h]
fmul dword ptr [ecx + 8]
mov ecx, dword ptr [esp + 064h]
faddp st(1), st(0)
fld dword ptr [esp + 0ACh]
fmul dword ptr [ebx + 8]
faddp st(1), st(0)
fstp dword ptr [ebx + 8]
fld dword ptr [esp + 0B4h]
fmul dword ptr [ecx]
fld dword ptr [esp + 0B0h]
fmul dword ptr [eax]
faddp st(1), st(0)
fld dword ptr [esp + 0ACh]
fmul dword ptr [edi]
faddp st(1), st(0)
fstp dword ptr [edi]
fld dword ptr [esp + 0B0h]
fmul dword ptr [eax + 4]
fld dword ptr [esp + 0B4h]
fmul dword ptr [ecx + 4]
faddp st(1), st(0)
fld dword ptr [esp + 0ACh]
fmul dword ptr [edi + 4]
faddp st(1), st(0)
fstp dword ptr [edi + 4]
fld dword ptr [esp + 0B0h]
fmul dword ptr [eax + 8]
fld dword ptr [esp + 0B4h]
fmul dword ptr [ecx + 8]
faddp st(1), st(0)
fld dword ptr [esp + 0ACh]
fmul dword ptr [edi + 8]
faddp st(1), st(0)
fstp dword ptr [edi + 8]
call near ptr _RwV3dNormalize
mov edx, dword ptr [esp + 04Ch]
fstp st(0)
fld dword ptr [esp + 0B4h]
mov ecx, dword ptr [esp + 048h]
fmul dword ptr [edx]
mov eax, dword ptr [esp + 044h]
fld dword ptr [esp + 0B0h]
add esp, 8
fmul dword ptr [ecx]
faddp st(1), st(0)
fld dword ptr [esp + 0A4h]
fmul dword ptr [eax]
faddp st(1), st(0)
fstp dword ptr [eax]
fld dword ptr [esp + 0A8h]
fmul dword ptr [ecx + 4]
fld dword ptr [esp + 0ACh]
fmul dword ptr [edx + 4]
faddp st(1), st(0)
fld dword ptr [esp + 0A4h]
fmul dword ptr [eax + 4]
mov dword ptr [esp + 06Ch], 0
mov dword ptr [esp + 070h], 0
mov dword ptr [esp + 074h], 0
faddp st(1), st(0)
mov dword ptr [esp + 078h], 0
mov dword ptr [esp + 07Ch], 0
mov byte ptr [esp + 018h], 0
fstp dword ptr [eax + 4]
movzx edx, byte ptr [ebp]
fld dword ptr [esp + 0A4h]
push edx
fmul dword ptr [esi]
push ecx
lea eax, [esp + 020h]
lea ecx, [esp + 074h]
fstp dword ptr [esp]
push eax
push ecx
mov byte ptr [esp + 029h], 0
mov byte ptr [esp + 02Ah], 0
mov byte ptr [esp + 02Bh], 0
call near ptr sub_5a4840
movzx edx, byte ptr [ebp + 1]
fld dword ptr [esp + 0B4h]
fmul dword ptr [esi + 4]
add esp, 010h
push edx
push ecx
lea eax, [esp + 020h]
lea ecx, [esp + 074h]
fstp dword ptr [esp]
push eax
push ecx
call near ptr sub_5a4840
movzx edx, byte ptr [ebp + 2]
fld dword ptr [esp + 0B4h]
fmul dword ptr [esi + 8]
add esp, 010h
push edx
push ecx
lea eax, [esp + 020h]
lea ecx, [esp + 074h]
fstp dword ptr [esp]
push eax
push ecx
call near ptr sub_5a4840
movzx edx, byte ptr [ebp + 3]
fld dword ptr [esp + 0B4h]
fmul dword ptr [esi + 0Ch]
add esp, 010h
push edx
push ecx
lea eax, [esp + 020h]
lea ecx, [esp + 074h]
fstp dword ptr [esp]
push eax
push ecx
call near ptr sub_5a4840
mov edx, dword ptr [esp + 038h]
movzx eax, byte ptr [edx]
fld dword ptr [esp + 0B8h]
mov ecx, dword ptr [esp + 044h]
add esp, 010h
push eax
fmul dword ptr [ecx]
push ecx
lea edx, [esp + 020h]
lea eax, [esp + 074h]
fstp dword ptr [esp]
push edx
push eax
call near ptr sub_5a4840
mov ecx, dword ptr [esp + 038h]
movzx edx, byte ptr [ecx + 1]
fld dword ptr [esp + 0B8h]
mov eax, dword ptr [esp + 044h]
add esp, 010h
push edx
fmul dword ptr [eax + 4]
push ecx
lea ecx, [esp + 020h]
fstp dword ptr [esp]
push ecx
lea edx, [esp + 078h]
push edx
call near ptr sub_5a4840
fld dword ptr [esp + 0B8h]
mov eax, dword ptr [esp + 038h]
movzx ecx, byte ptr [eax + 2]
mov edx, dword ptr [esp + 044h]
add esp, 010h
push ecx
fmul dword ptr [edx + 8]
push ecx
lea eax, [esp + 020h]
lea ecx, [esp + 074h]
fstp dword ptr [esp]
push eax
push ecx
call near ptr sub_5a4840
mov edx, dword ptr [esp + 038h]
movzx eax, byte ptr [edx + 3]
fld dword ptr [esp + 0B8h]
mov ecx, dword ptr [esp + 044h]
add esp, 010h
push eax
fmul dword ptr [ecx + 0Ch]
push ecx
lea edx, [esp + 020h]
lea eax, [esp + 074h]
fstp dword ptr [esp]
push edx
push eax
call near ptr sub_5a4840
mov ecx, dword ptr [esp + 03Ch]
movzx edx, byte ptr [ecx]
fld dword ptr [esp + 0BCh]
mov eax, dword ptr [esp + 048h]
add esp, 010h
push edx
fmul dword ptr [eax]
push ecx
lea ecx, [esp + 020h]
lea edx, [esp + 074h]
fstp dword ptr [esp]
push ecx
push edx
call near ptr sub_5a4840
mov eax, dword ptr [esp + 03Ch]
movzx ecx, byte ptr [eax + 1]
fld dword ptr [esp + 0BCh]
mov edx, dword ptr [esp + 048h]
add esp, 010h
push ecx
fmul dword ptr [edx + 4]
push ecx
lea eax, [esp + 020h]
lea ecx, [esp + 074h]
fstp dword ptr [esp]
push eax
push ecx
call near ptr sub_5a4840
mov edx, dword ptr [esp + 03Ch]
movzx eax, byte ptr [edx + 2]
fld dword ptr [esp + 0BCh]
mov ecx, dword ptr [esp + 048h]
add esp, 010h
push eax
fmul dword ptr [ecx + 8]
push ecx
lea edx, [esp + 020h]
lea eax, [esp + 074h]
fstp dword ptr [esp]
push edx
push eax
call near ptr sub_5a4840
mov ecx, dword ptr [esp + 03Ch]
movzx edx, byte ptr [ecx + 3]
fld dword ptr [esp + 0BCh]
add esp, 010h
push edx
mov eax, dword ptr [esp + 03Ch]
fmul dword ptr [eax + 0Ch]
push ecx
lea ecx, [esp + 020h]
lea edx, [esp + 074h]
fstp dword ptr [esp]
push ecx
push edx
call near ptr sub_5a4840
fld dword ptr [esp + 08Ch]
mov al, byte ptr [esp + 028h]
fcomp dword ptr ds:[fZero]
mov ecx, dword ptr [esp + 07Ch]
mov dl, byte ptr [esp + 029h]
mov byte ptr [ebp], al
mov eax, dword ptr [esp + 080h]
mov dword ptr [esi], ecx
mov cl, byte ptr [esp + 02Ah]
mov byte ptr [ebp + 1], dl
mov edx, dword ptr [esp + 084h]
mov dword ptr [esi + 4], eax
mov al, byte ptr [esp + 02Bh]
mov byte ptr [ebp + 2], cl
mov ecx, dword ptr [esp + 088h]
mov dword ptr [esi + 8], edx
mov byte ptr [ebp + 3], al
fnstsw ax
add esp, 010h
test ah, 044h
mov dword ptr [esi + 0Ch], ecx
jnp short loc_5a4e4d
fld dword ptr [esp + 078h]
fadd dword ptr [esp + 074h]
fadd dword ptr [esp + 070h]
fadd dword ptr [esp + 06Ch]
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
loc_5a4e4d:
mov ecx, dword ptr [esp + 050h]
mov edx, dword ptr [esp + 04Ch]
mov eax, 0Ch
add ecx, eax
add edx, eax
mov dword ptr [esp + 050h], ecx
mov ecx, dword ptr [esp + 058h]
add ecx, eax
mov dword ptr [esp + 04Ch], edx
mov edx, dword ptr [esp + 05Ch]
add edx, eax
mov dword ptr [esp + 058h], ecx
mov ecx, dword ptr [esp + 03Ch]
add ebx, eax
add edi, eax
mov dword ptr [esp + 05Ch], edx
mov edx, dword ptr [esp + 040h]
mov eax, 8
add ecx, eax
add edx, eax
mov dword ptr [esp + 03Ch], ecx
mov ecx, dword ptr [esp + 044h]
add ecx, eax
mov dword ptr [esp + 040h], edx
mov edx, dword ptr [esp + 02Ch]
mov dword ptr [esp + 044h], ecx
mov ecx, dword ptr [esp + 028h]
mov eax, 4
add edx, eax
add ecx, eax
add ebp, eax
mov dword ptr [esp + 02Ch], edx
mov edx, dword ptr [esp + 034h]
mov eax, 010h
add edx, eax
mov dword ptr [esp + 028h], ecx
mov ecx, dword ptr [esp + 038h]
add ecx, eax
add esi, eax
mov eax, dword ptr [esp + 010h]
mov dword ptr [esp + 034h], edx
mov edx, dword ptr [esp + 060h]
mov dword ptr [esp + 038h], ecx
mov ecx, dword ptr [edx + 014h]
inc eax
cmp eax, ecx
mov dword ptr [esp + 010h], eax
jl near ptr loc_5a4a50
mov esi, edx
loc_5a4ef1:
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
add esp, 080h
ret
db 090h,090h,090h
.text ends
end
