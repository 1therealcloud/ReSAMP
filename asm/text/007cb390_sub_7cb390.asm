.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RpSkinGetSkinToBoneMatrices:near
extern _Z13RwFrameGetLTMP7RwFrame:near
extern _Z14RwMatrixInvertP11RwMatrixTagPKS_:near
extern _Z16RwMatrixMultiplyP11RwMatrixTagPKS_S2_:near
extern unk_c978ac:byte
public sub_7cb390
public loc_7cb40c
public loc_7cb45b
public loc_7cb47f
public loc_7cb483
public loc_7cb4b2
public loc_7cb4eb
public loc_7cb4ef
public loc_7cb533
public loc_7cb535
.text segment byte public use32 'CODE'
sub_7cb390:
sub esp, 088h
xor eax, eax
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 0A0h]
test esi, esi
push edi
je near ptr loc_7cb535
mov eax, dword ptr [esp + 0A0h]
mov edi, dword ptr ds:[unk_c978ac]
push eax
mov dword ptr [esp + 018h], edi
call near ptr _RpSkinGetSkinToBoneMatrices
mov dword ptr [esp + 014h], eax
mov eax, dword ptr [esi]
add esp, 4
test al, 2
je near ptr loc_7cb45b
mov ecx, dword ptr [esp + 09Ch]
mov eax, dword ptr [ecx + 4]
push eax
call near ptr _Z13RwFrameGetLTMP7RwFrame
lea edx, [esp + 01Ch]
push eax
push edx
call near ptr _Z14RwMatrixInvertP11RwMatrixTagPKS_
mov eax, dword ptr [esi + 4]
add esp, 0Ch
xor ebp, ebp
test eax, eax
jle near ptr loc_7cb533
mov eax, dword ptr [esp + 010h]
mov ecx, edi
xor ebx, ebx
sub eax, ecx
mov dword ptr [esp + 010h], eax
loc_7cb40c:
mov eax, dword ptr [esi + 010h]
mov eax, dword ptr [eax + ebx*1 + 0Ch]
push eax
call near ptr _Z13RwFrameGetLTMP7RwFrame
mov ecx, dword ptr [esp + 014h]
push eax
add ecx, edi
lea edx, [esp + 060h]
push ecx
push edx
call near ptr _Z16RwMatrixMultiplyP11RwMatrixTagPKS_S2_
lea eax, [esp + 028h]
lea ecx, [esp + 068h]
push eax
push ecx
push edi
call near ptr _Z16RwMatrixMultiplyP11RwMatrixTagPKS_S2_
mov eax, dword ptr [esi + 4]
add esp, 01Ch
inc ebp
add ebx, 010h
add edi, 040h
cmp ebp, eax
jl short loc_7cb40c
mov eax, dword ptr [esp + 014h]
pop edi
pop esi
pop ebp
pop ebx
add esp, 088h
ret
loc_7cb45b:
test ah, 040h
je short loc_7cb4b2
mov eax, dword ptr [esi + 4]
xor ebp, ebp
test eax, eax
jle near ptr loc_7cb533
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 014h]
xor ebx, ebx
sub eax, ecx
mov dword ptr [esp + 010h], eax
jmp short loc_7cb483
loc_7cb47f:
mov eax, dword ptr [esp + 010h]
loc_7cb483:
mov edx, dword ptr [esi + 8]
add eax, edi
add edx, ebx
push edx
push eax
push edi
call near ptr _Z16RwMatrixMultiplyP11RwMatrixTagPKS_S2_
mov eax, dword ptr [esi + 4]
add esp, 0Ch
inc ebp
add ebx, 040h
add edi, 040h
cmp ebp, eax
jl short loc_7cb47f
mov eax, dword ptr [esp + 014h]
pop edi
pop esi
pop ebp
pop ebx
add esp, 088h
ret
loc_7cb4b2:
mov ecx, dword ptr [esp + 09Ch]
mov edx, dword ptr [ecx + 4]
push edx
call near ptr _Z13RwFrameGetLTMP7RwFrame
push eax
lea eax, [esp + 060h]
push eax
call near ptr _Z14RwMatrixInvertP11RwMatrixTagPKS_
mov eax, dword ptr [esi + 4]
add esp, 0Ch
xor ebp, ebp
test eax, eax
jle short loc_7cb533
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 014h]
xor ebx, ebx
sub eax, ecx
mov dword ptr [esp + 010h], eax
jmp short loc_7cb4ef
loc_7cb4eb:
mov eax, dword ptr [esp + 010h]
loc_7cb4ef:
mov ecx, dword ptr [esi + 8]
lea edx, [edi + eax*1]
add ecx, ebx
lea eax, [esp + 018h]
push ecx
push edx
push eax
call near ptr _Z16RwMatrixMultiplyP11RwMatrixTagPKS_S2_
lea ecx, [esp + 064h]
lea edx, [esp + 024h]
push ecx
push edx
push edi
call near ptr _Z16RwMatrixMultiplyP11RwMatrixTagPKS_S2_
mov eax, dword ptr [esi + 4]
add esp, 018h
inc ebp
add ebx, 040h
add edi, 040h
cmp ebp, eax
jl short loc_7cb4eb
mov eax, dword ptr [esp + 014h]
pop edi
pop esi
pop ebp
pop ebx
add esp, 088h
ret
loc_7cb533:
mov eax, edi
loc_7cb535:
pop edi
pop esi
pop ebp
pop ebx
add esp, 088h
ret
.text ends
end
