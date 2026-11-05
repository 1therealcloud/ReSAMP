.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RpSkinGetSkinToBoneMatrices:near
extern _RwEngineInstance:byte
extern _Z13RwFrameGetLTMP7RwFrame:near
extern _Z14RwMatrixInvertP11RwMatrixTagPKS_:near
extern _Z16RwMatrixMultiplyP11RwMatrixTagPKS_S2_:near
extern __rwD3D9MatrixMultiplyTranspose:near
extern unk_c978ac:byte
extern unk_c978d4:byte
extern unk_c978d8:byte
extern unk_c978dc:byte
public __rwD3D9SkinPrepareMatrixTransposed
public loc_7ca893
public loc_7ca8f5
public loc_7ca93a
public loc_7ca95a
public loc_7ca95e
public loc_7ca980
public loc_7ca9b5
public loc_7ca9b9
public loc_7ca9ee
public loc_7caa17
.text segment byte public use32 'CODE'
__rwD3D9SkinPrepareMatrixTransposed:
mov eax, dword ptr ds:[unk_c978d4]
sub esp, 084h
push esi
mov esi, dword ptr [esp + 094h]
cmp eax, esi
jne short loc_7ca893
mov ecx, dword ptr ds:[_RwEngineInstance]
xor eax, eax
mov ax, word ptr [ecx + 8]
mov ecx, dword ptr ds:[unk_c978d8]
cmp ecx, eax
jne short loc_7ca893
mov eax, dword ptr [esp + 08Ch]
mov edx, dword ptr ds:[unk_c978dc]
cmp edx, dword ptr [eax + 4]
je near ptr loc_7caa17
loc_7ca893:
push ebx
push ebp
test esi, esi
push edi
je near ptr loc_7ca9ee
mov ecx, dword ptr [esp + 09Ch]
mov edi, dword ptr ds:[unk_c978ac]
push ecx
call near ptr _RpSkinGetSkinToBoneMatrices
mov dword ptr [esp + 014h], eax
mov eax, dword ptr [esi]
add esp, 4
test al, 2
je short loc_7ca93a
mov edx, dword ptr [esp + 098h]
mov eax, dword ptr [edx + 4]
push eax
call near ptr _Z13RwFrameGetLTMP7RwFrame
lea ecx, [esp + 018h]
push eax
push ecx
call near ptr _Z14RwMatrixInvertP11RwMatrixTagPKS_
mov eax, dword ptr [esi + 4]
add esp, 0Ch
xor ebp, ebp
test eax, eax
jle near ptr loc_7ca9ee
mov eax, dword ptr [esp + 010h]
xor ebx, ebx
sub eax, edi
mov dword ptr [esp + 010h], eax
loc_7ca8f5:
mov edx, dword ptr [esi + 010h]
mov eax, dword ptr [ebx + edx*1 + 0Ch]
push eax
call near ptr _Z13RwFrameGetLTMP7RwFrame
mov ecx, dword ptr [esp + 014h]
push eax
add ecx, edi
lea edx, [esp + 05Ch]
push ecx
push edx
call near ptr _Z16RwMatrixMultiplyP11RwMatrixTagPKS_S2_
lea eax, [esp + 024h]
lea ecx, [esp + 064h]
push eax
push ecx
push edi
call near ptr __rwD3D9MatrixMultiplyTranspose
mov eax, dword ptr [esi + 4]
add esp, 01Ch
inc ebp
add ebx, 010h
add edi, 040h
cmp ebp, eax
jl short loc_7ca8f5
jmp near ptr loc_7ca9ee
loc_7ca93a:
test ah, 040h
je short loc_7ca980
mov eax, dword ptr [esi + 4]
xor ebx, ebx
test eax, eax
jle near ptr loc_7ca9ee
mov eax, dword ptr [esp + 010h]
xor ebp, ebp
sub eax, edi
mov dword ptr [esp + 010h], eax
jmp short loc_7ca95e
loc_7ca95a:
mov eax, dword ptr [esp + 010h]
loc_7ca95e:
mov edx, dword ptr [esi + 8]
add eax, edi
add edx, ebp
push edx
push eax
push edi
call near ptr __rwD3D9MatrixMultiplyTranspose
mov eax, dword ptr [esi + 4]
add esp, 0Ch
inc ebx
add ebp, 040h
add edi, 040h
cmp ebx, eax
jl short loc_7ca95a
jmp short loc_7ca9ee
loc_7ca980:
mov ecx, dword ptr [esp + 098h]
mov edx, dword ptr [ecx + 4]
push edx
call near ptr _Z13RwFrameGetLTMP7RwFrame
push eax
lea eax, [esp + 01Ch]
push eax
call near ptr _Z14RwMatrixInvertP11RwMatrixTagPKS_
mov eax, dword ptr [esi + 4]
add esp, 0Ch
xor ebx, ebx
test eax, eax
jle short loc_7ca9ee
mov eax, dword ptr [esp + 010h]
xor ebp, ebp
sub eax, edi
mov dword ptr [esp + 010h], eax
jmp short loc_7ca9b9
loc_7ca9b5:
mov eax, dword ptr [esp + 010h]
loc_7ca9b9:
mov ecx, dword ptr [esi + 8]
lea edx, [edi + eax*1]
add ecx, ebp
lea eax, [esp + 054h]
push ecx
push edx
push eax
call near ptr _Z16RwMatrixMultiplyP11RwMatrixTagPKS_S2_
lea ecx, [esp + 020h]
lea edx, [esp + 060h]
push ecx
push edx
push edi
call near ptr __rwD3D9MatrixMultiplyTranspose
mov eax, dword ptr [esi + 4]
add esp, 018h
inc ebx
add ebp, 040h
add edi, 040h
cmp ebx, eax
jl short loc_7ca9b5
loc_7ca9ee:
mov ecx, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr [esp + 098h]
xor eax, eax
mov dword ptr ds:[unk_c978d4], esi
mov ax, word ptr [ecx + 8]
pop edi
mov dword ptr ds:[unk_c978d8], eax
mov eax, dword ptr [edx + 4]
pop ebp
mov dword ptr ds:[unk_c978dc], eax
pop ebx
loc_7caa17:
mov eax, dword ptr ds:[unk_c978ac]
pop esi
add esp, 084h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
