.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RpSkinGetSkinToBoneMatrices:near
extern _Z13RwFrameGetLTMP7RwFrame:near
extern _Z16RwMatrixMultiplyP11RwMatrixTagPKS_S2_:near
extern unk_c978ac:byte
public sub_7cb540
public loc_7cb592
public loc_7cb5ca
public loc_7cb602
public loc_7cb606
public loc_7cb647
public loc_7cb65e
public loc_7cb662
public loc_7cb68f
public loc_7cb691
.text segment byte public use32 'CODE'
sub_7cb540:
sub esp, 040h
xor eax, eax
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 058h]
test esi, esi
push edi
je near ptr loc_7cb691
mov eax, dword ptr [esp + 058h]
mov edi, dword ptr ds:[unk_c978ac]
push eax
mov dword ptr [esp + 060h], edi
call near ptr _RpSkinGetSkinToBoneMatrices
mov ecx, dword ptr [esi]
add esp, 4
test cl, 2
mov dword ptr [esp + 058h], eax
je short loc_7cb5ca
mov eax, dword ptr [esi + 4]
xor ebp, ebp
test eax, eax
jle near ptr loc_7cb68f
mov eax, dword ptr [esp + 058h]
mov ecx, edi
xor ebx, ebx
sub eax, ecx
mov dword ptr [esp + 058h], eax
loc_7cb592:
mov ecx, dword ptr [esi + 010h]
mov edx, dword ptr [ecx + ebx*1 + 0Ch]
push edx
call near ptr _Z13RwFrameGetLTMP7RwFrame
push eax
mov eax, dword ptr [esp + 060h]
add eax, edi
push eax
push edi
call near ptr _Z16RwMatrixMultiplyP11RwMatrixTagPKS_S2_
mov eax, dword ptr [esi + 4]
add esp, 010h
inc ebp
add ebx, 010h
add edi, 040h
cmp ebp, eax
jl short loc_7cb592
mov eax, dword ptr [esp + 05Ch]
pop edi
pop esi
pop ebp
pop ebx
add esp, 040h
ret
loc_7cb5ca:
test ch, 040h
je short loc_7cb647
mov ecx, dword ptr [esp + 054h]
mov edx, dword ptr [ecx + 4]
push edx
call near ptr _Z13RwFrameGetLTMP7RwFrame
mov dword ptr [esp + 058h], eax
mov eax, dword ptr [esi + 4]
add esp, 4
xor ebp, ebp
test eax, eax
jle near ptr loc_7cb68f
mov eax, dword ptr [esp + 058h]
mov ecx, dword ptr [esp + 05Ch]
xor ebx, ebx
sub eax, ecx
mov dword ptr [esp + 058h], eax
jmp short loc_7cb606
loc_7cb602:
mov eax, dword ptr [esp + 058h]
loc_7cb606:
mov ecx, dword ptr [esi + 8]
lea edx, [edi + eax*1]
add ecx, ebx
lea eax, [esp + 010h]
push ecx
push edx
push eax
call near ptr _Z16RwMatrixMultiplyP11RwMatrixTagPKS_S2_
mov ecx, dword ptr [esp + 060h]
lea edx, [esp + 01Ch]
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
jl short loc_7cb602
mov eax, dword ptr [esp + 05Ch]
pop edi
pop esi
pop ebp
pop ebx
add esp, 040h
ret
loc_7cb647:
mov ecx, dword ptr [esi + 4]
xor ebp, ebp
test ecx, ecx
jle short loc_7cb68f
mov ecx, dword ptr [esp + 05Ch]
xor ebx, ebx
sub eax, ecx
mov dword ptr [esp + 058h], eax
jmp short loc_7cb662
loc_7cb65e:
mov eax, dword ptr [esp + 058h]
loc_7cb662:
mov ecx, dword ptr [esi + 8]
lea edx, [edi + eax*1]
add ecx, ebx
push ecx
push edx
push edi
call near ptr _Z16RwMatrixMultiplyP11RwMatrixTagPKS_S2_
mov eax, dword ptr [esi + 4]
add esp, 0Ch
inc ebp
add ebx, 040h
add edi, 040h
cmp ebp, eax
jl short loc_7cb65e
mov eax, dword ptr [esp + 05Ch]
pop edi
pop esi
pop ebp
pop ebx
add esp, 040h
ret
loc_7cb68f:
mov eax, edi
loc_7cb691:
pop edi
pop esi
pop ebp
pop ebx
add esp, 040h
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
