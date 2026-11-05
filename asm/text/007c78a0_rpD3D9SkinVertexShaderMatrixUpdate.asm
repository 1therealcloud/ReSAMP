.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RpSkinGetSkinToBoneMatrices:near
extern _RwEngineInstance:byte
extern _Z13RwFrameGetLTMP7RwFrame:near
extern _Z16RwMatrixMultiplyP11RwMatrixTagPKS_S2_:near
extern __rwD3D9VSGetInverseWorldMatrix:near
extern unk_c978a4:byte
extern unk_c978d4:byte
extern unk_c978d8:byte
extern unk_c978dc:byte
public __rpD3D9SkinVertexShaderMatrixUpdate
public loc_7c78f4
public loc_7c7961
public loc_7c7a0a
public loc_7c7a37
public loc_7c7a3b
public loc_7c7ab9
public loc_7c7aea
public loc_7c7aee
public loc_7c7b7c
.text segment byte public use32 'CODE'
__rpD3D9SkinVertexShaderMatrixUpdate:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr ds:[unk_c978a4]
sub esp, 0C4h
push ebx
push ebp
push esi
push edi
mov edi, dword ptr [ecx + eax*1]
xor ebp, ebp
cmp edi, ebp
je near ptr loc_7c7b7c
mov ecx, dword ptr ds:[unk_c978d4]
cmp ecx, edi
mov ecx, dword ptr ds:[_RwEngineInstance]
jne short loc_7c78f4
mov esi, dword ptr ds:[unk_c978d8]
xor edx, edx
mov dx, word ptr [ecx + 8]
not edx
cmp esi, edx
jne short loc_7c78f4
mov edx, dword ptr ds:[unk_c978dc]
mov esi, dword ptr [eax + 4]
cmp edx, esi
je near ptr loc_7c7b7c
loc_7c78f4:
xor edx, edx
mov dword ptr ds:[unk_c978d4], edi
mov dx, word ptr [ecx + 8]
mov ecx, dword ptr [esp + 0E0h]
not edx
mov dword ptr ds:[unk_c978d8], edx
mov eax, dword ptr [eax + 4]
push ecx
mov dword ptr ds:[unk_c978dc], eax
call near ptr _RpSkinGetSkinToBoneMatrices
mov ebx, eax
mov eax, dword ptr [edi]
add esp, 4
test al, 2
je near ptr loc_7c7a0a
mov esi, dword ptr [edi + 010h]
lea edx, [esp + 094h]
push edx
mov dword ptr [esp + 064h], ebp
call near ptr __rwD3D9VSGetInverseWorldMatrix
mov eax, dword ptr [edi + 4]
add esp, 4
cmp eax, ebp
mov dword ptr [esp + 010h], ebp
jle near ptr loc_7c7b7c
mov eax, dword ptr [esp + 0D8h]
mov ebp, ebx
lea ebx, [esi + 0Ch]
lea esi, [eax + 028h]
loc_7c7961:
mov eax, dword ptr [ebx]
push eax
call near ptr _Z13RwFrameGetLTMP7RwFrame
push eax
lea ecx, [esp + 05Ch]
push ebp
push ecx
call near ptr _Z16RwMatrixMultiplyP11RwMatrixTagPKS_S2_
lea edx, [esp + 0A4h]
lea eax, [esp + 064h]
push edx
lea ecx, [esp + 028h]
push eax
push ecx
call near ptr _Z16RwMatrixMultiplyP11RwMatrixTagPKS_S2_
mov edx, dword ptr [esp + 030h]
mov eax, dword ptr [esp + 040h]
mov ecx, dword ptr [esp + 050h]
mov dword ptr [esi - 028h], edx
mov edx, dword ptr [esp + 060h]
mov dword ptr [esi - 024h], eax
mov eax, dword ptr [esp + 034h]
mov dword ptr [esi - 020h], ecx
mov ecx, dword ptr [esp + 044h]
mov dword ptr [esi - 01Ch], edx
mov edx, dword ptr [esp + 054h]
mov dword ptr [esi - 018h], eax
mov eax, dword ptr [esp + 064h]
mov dword ptr [esi - 014h], ecx
mov ecx, dword ptr [esp + 038h]
mov dword ptr [esi - 010h], edx
mov edx, dword ptr [esp + 048h]
mov dword ptr [esi - 0Ch], eax
mov eax, dword ptr [esp + 058h]
mov dword ptr [esi - 8], ecx
mov ecx, dword ptr [esp + 068h]
mov dword ptr [esi - 4], edx
mov dword ptr [esi], eax
mov eax, dword ptr [esp + 02Ch]
add esp, 01Ch
mov dword ptr [esi + 4], ecx
mov ecx, dword ptr [edi + 4]
inc eax
add ebx, 010h
add ebp, 040h
add esi, 030h
cmp eax, ecx
mov dword ptr [esp + 010h], eax
jl near ptr loc_7c7961
pop edi
pop esi
pop ebp
pop ebx
add esp, 0C4h
ret
loc_7c7a0a:
mov edx, dword ptr [edi + 8]
test ah, 040h
mov dword ptr [esp + 010h], edx
je near ptr loc_7c7ab9
cmp dword ptr [edi + 4], ebp
jle near ptr loc_7c7b7c
mov eax, dword ptr [esp + 0D8h]
lea esi, [eax + 028h]
mov eax, edx
sub eax, ebx
mov dword ptr [esp + 010h], eax
jmp short loc_7c7a3b
loc_7c7a37:
mov eax, dword ptr [esp + 010h]
loc_7c7a3b:
lea ecx, [ebx + eax*1]
lea edx, [esp + 014h]
push ecx
push ebx
push edx
call near ptr _Z16RwMatrixMultiplyP11RwMatrixTagPKS_S2_
mov eax, dword ptr [esp + 020h]
mov ecx, dword ptr [esp + 030h]
mov edx, dword ptr [esp + 040h]
mov dword ptr [esi - 028h], eax
mov eax, dword ptr [esp + 050h]
mov dword ptr [esi - 024h], ecx
mov ecx, dword ptr [esp + 024h]
mov dword ptr [esi - 020h], edx
mov edx, dword ptr [esp + 034h]
mov dword ptr [esi - 01Ch], eax
mov eax, dword ptr [esp + 044h]
mov dword ptr [esi - 018h], ecx
mov ecx, dword ptr [esp + 054h]
mov dword ptr [esi - 014h], edx
mov edx, dword ptr [esp + 028h]
mov dword ptr [esi - 010h], eax
mov eax, dword ptr [esp + 038h]
mov dword ptr [esi - 0Ch], ecx
mov ecx, dword ptr [esp + 048h]
mov dword ptr [esi - 8], edx
mov edx, dword ptr [esp + 058h]
mov dword ptr [esi - 4], eax
mov dword ptr [esi], ecx
add esp, 0Ch
mov dword ptr [esi + 4], edx
mov eax, dword ptr [edi + 4]
inc ebp
add ebx, 040h
add esi, 030h
cmp ebp, eax
jl short loc_7c7a37
pop edi
pop esi
pop ebp
pop ebx
add esp, 0C4h
ret
loc_7c7ab9:
lea eax, [esp + 094h]
push eax
call near ptr __rwD3D9VSGetInverseWorldMatrix
mov eax, dword ptr [edi + 4]
add esp, 4
cmp eax, ebp
jle near ptr loc_7c7b7c
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 0D8h]
sub eax, ebx
lea esi, [ecx + 028h]
mov dword ptr [esp + 010h], eax
jmp short loc_7c7aee
loc_7c7aea:
mov eax, dword ptr [esp + 010h]
loc_7c7aee:
lea edx, [ebx + eax*1]
lea eax, [esp + 054h]
push edx
push ebx
push eax
call near ptr _Z16RwMatrixMultiplyP11RwMatrixTagPKS_S2_
lea ecx, [esp + 0A0h]
lea edx, [esp + 060h]
push ecx
lea eax, [esp + 024h]
push edx
push eax
call near ptr _Z16RwMatrixMultiplyP11RwMatrixTagPKS_S2_
mov ecx, dword ptr [esp + 02Ch]
mov edx, dword ptr [esp + 03Ch]
mov eax, dword ptr [esp + 04Ch]
mov dword ptr [esi - 028h], ecx
mov ecx, dword ptr [esp + 05Ch]
mov dword ptr [esi - 024h], edx
mov edx, dword ptr [esp + 030h]
mov dword ptr [esi - 020h], eax
mov eax, dword ptr [esp + 040h]
mov dword ptr [esi - 01Ch], ecx
mov ecx, dword ptr [esp + 050h]
mov dword ptr [esi - 018h], edx
mov edx, dword ptr [esp + 060h]
mov dword ptr [esi - 014h], eax
mov eax, dword ptr [esp + 034h]
mov dword ptr [esi - 010h], ecx
mov ecx, dword ptr [esp + 044h]
mov dword ptr [esi - 0Ch], edx
mov edx, dword ptr [esp + 054h]
mov dword ptr [esi - 8], eax
mov eax, dword ptr [esp + 064h]
mov dword ptr [esi - 4], ecx
mov dword ptr [esi], edx
add esp, 018h
mov dword ptr [esi + 4], eax
mov eax, dword ptr [edi + 4]
inc ebp
add ebx, 040h
add esi, 030h
cmp ebp, eax
jl near ptr loc_7c7aea
loc_7c7b7c:
pop edi
pop esi
pop ebp
pop ebx
add esp, 0C4h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
