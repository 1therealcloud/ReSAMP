.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z10RwErrorSetP7RwError:near
extern _Z21RwImageAllocatePixelsP7RwImage:near
extern _Z27_rwPluginRegistryInitObjectPK16RwPluginRegistryPv:near
extern _Z29_rwPluginRegistryDeInitObjectPK16RwPluginRegistryPv:near
extern _Z8_rwerroriz:near
extern sub_803790:near
extern sub_803840:near
extern unk_8e2670:byte
extern unk_c9a65c:byte
public _RwImageApplyMask
public loc_802b62
public loc_802be4
public loc_802c12
public loc_802c27
public loc_802c2c
public loc_802c35
public loc_802c6a
public loc_802cbf
public loc_802ceb
public loc_802cef
public loc_802d23
public loc_802d35
public loc_802d39
public loc_802d90
public loc_802db8
public loc_802ddc
public loc_802dfe
public loc_802e14
public loc_802e20
public loc_802e3b
public loc_802e3f
public loc_802e61
public loc_802e6b
public loc_802e8e
.text segment byte public use32 'CODE'
_RwImageApplyMask:
sub esp, 010h
push ebx
mov ebx, dword ptr [esp + 018h]
push ebp
mov ebp, dword ptr [esp + 020h]
mov eax, dword ptr [ebx + 4]
push esi
mov ecx, dword ptr [ebp + 4]
push edi
cmp eax, ecx
mov dword ptr [esp + 024h], eax
jne near ptr loc_802e6b
mov edi, dword ptr [ebx + 8]
mov eax, dword ptr [ebp + 8]
cmp edi, eax
jne near ptr loc_802e6b
mov esi, dword ptr [ebx + 0Ch]
cmp esi, 4
je short loc_802b62
cmp esi, 8
je short loc_802b62
cmp esi, 020h
je near ptr loc_802db8
push 080000009h
mov dword ptr [esp + 01Ch], 1
call near ptr _Z8_rwerroriz
mov dword ptr [esp + 020h], eax
lea eax, [esp + 01Ch]
push eax
call near ptr _Z10RwErrorSetP7RwError
add esp, 8
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 010h
ret
loc_802b62:
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c9a65c]
push 030018h
mov edx, dword ptr [ecx + eax*1]
push edx
call dword ptr [eax + 0144h]
mov ebp, eax
xor eax, eax
add esp, 8
cmp ebp, eax
je near ptr loc_802e8e
mov ecx, dword ptr [esp + 024h]
push ebp
push offset unk_8e2670
mov dword ptr [ebp + 4], ecx
mov dword ptr [ebp + 8], edi
mov dword ptr [ebp + 0Ch], esi
mov dword ptr [ebp + 014h], eax
mov dword ptr [ebp + 018h], eax
mov dword ptr [ebp], eax
call near ptr _Z27_rwPluginRegistryInitObjectPK16RwPluginRegistryPv
add esp, 8
push ebp
call near ptr _Z21RwImageAllocatePixelsP7RwImage
add esp, 4
test eax, eax
jne short loc_802c12
test byte ptr [ebp], 1
je short loc_802be4
mov edx, dword ptr [ebp + 014h]
mov eax, dword ptr ds:[_RwEngineInstance]
push edx
call dword ptr [eax + 0138h]
xor eax, eax
add esp, 4
mov dword ptr [ebp + 014h], eax
mov dword ptr [ebp + 018h], eax
mov eax, dword ptr [ebp]
and al, 0FEh
mov dword ptr [ebp], eax
loc_802be4:
push ebp
push offset unk_8e2670
call near ptr _Z29_rwPluginRegistryDeInitObjectPK16RwPluginRegistryPv
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c9a65c]
push ebp
mov edx, dword ptr [ecx + eax*1]
push edx
call dword ptr [eax + 0148h]
add esp, 010h
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 010h
ret
loc_802c12:
mov eax, dword ptr [ebp + 0Ch]
mov ecx, dword ptr [ebx + 0Ch]
push ebx
cmp eax, ecx
mov esi, ebp
push ebp
jne short loc_802c27
call near ptr sub_803790
jmp short loc_802c2c
loc_802c27:
call near ptr sub_803840
loc_802c2c:
add esp, 8
test eax, eax
jne short loc_802c35
xor esi, esi
loc_802c35:
mov eax, dword ptr [esi]
and al, 0FDh
mov dword ptr [esi], eax
mov ecx, dword ptr [ebx]
and ecx, 2
or ecx, eax
mov dword ptr [esi], ecx
mov al, byte ptr [ebx]
test al, 1
je short loc_802c6a
mov edx, dword ptr [ebx + 014h]
mov eax, dword ptr ds:[_RwEngineInstance]
push edx
call dword ptr [eax + 0138h]
xor eax, eax
add esp, 4
mov dword ptr [ebx + 014h], eax
mov dword ptr [ebx + 018h], eax
mov eax, dword ptr [ebx]
and al, 0FEh
mov dword ptr [ebx], eax
loc_802c6a:
push ebx
mov dword ptr [ebx + 0Ch], 020h
call near ptr _Z21RwImageAllocatePixelsP7RwImage
mov ecx, dword ptr [ebp + 0Ch]
mov eax, dword ptr [ebx + 0Ch]
add esp, 4
mov edi, ebx
cmp eax, ecx
mov dword ptr [esp + 024h], edi
jne near ptr loc_802d23
mov eax, dword ptr [ebx + 018h]
test eax, eax
je short loc_802cbf
mov esi, dword ptr [ebp + 018h]
test esi, esi
je short loc_802cbf
cmp ecx, 8
jg short loc_802cbf
mov edx, 1
mov edi, eax
shl edx, cl
shl edx, 2
mov ecx, edx
mov eax, ecx
shr ecx, 2
rep movsd
mov ecx, eax
and ecx, 3
rep movsb
mov edi, ebx
loc_802cbf:
mov ecx, dword ptr [ebx + 0Ch]
mov edx, dword ptr [ebx + 8]
add ecx, 7
mov esi, dword ptr [ebp + 014h]
sar ecx, 3
imul ecx, dword ptr [ebx + 4]
mov eax, dword ptr [ebx + 014h]
mov dword ptr [esp + 018h], ecx
test edx, edx
mov dword ptr [esp + 010h], esi
mov dword ptr [esp + 014h], 0
jle short loc_802d39
jmp short loc_802cef
loc_802ceb:
mov ecx, dword ptr [esp + 018h]
loc_802cef:
mov edx, ecx
mov edi, eax
shr ecx, 2
rep movsd
mov ecx, edx
and ecx, 3
rep movsb
mov esi, dword ptr [esp + 010h]
mov ecx, dword ptr [ebp + 010h]
mov edx, dword ptr [ebx + 010h]
add esi, ecx
mov ecx, dword ptr [esp + 014h]
add eax, edx
mov edx, dword ptr [ebx + 8]
inc ecx
cmp ecx, edx
mov dword ptr [esp + 010h], esi
mov dword ptr [esp + 014h], ecx
jl short loc_802ceb
jmp short loc_802d35
loc_802d23:
push ebp
push ebx
call near ptr sub_803840
add esp, 8
test eax, eax
jne short loc_802d39
mov dword ptr [esp + 024h], eax
loc_802d35:
mov edi, dword ptr [esp + 024h]
loc_802d39:
mov eax, dword ptr [edi]
and al, 0FDh
mov dword ptr [edi], eax
mov ecx, dword ptr [ebp]
and ecx, 2
or ecx, eax
mov dword ptr [edi], ecx
mov edx, dword ptr [ebp + 014h]
mov eax, dword ptr ds:[_RwEngineInstance]
push edx
call dword ptr [eax + 0138h]
mov ecx, dword ptr [ebp]
add esp, 4
and ecx, 0FFFFFFFEh
xor esi, esi
mov al, cl
mov dword ptr [ebp + 014h], esi
test al, 1
mov dword ptr [ebp + 018h], esi
mov dword ptr [ebp], ecx
je short loc_802d90
mov ecx, dword ptr ds:[_RwEngineInstance]
push esi
call dword ptr [ecx + 0138h]
mov eax, dword ptr [ebp]
add esp, 4
and al, 0FEh
mov dword ptr [ebp + 014h], esi
mov dword ptr [ebp + 018h], esi
mov dword ptr [ebp], eax
loc_802d90:
push ebp
push offset unk_8e2670
call near ptr _Z29_rwPluginRegistryDeInitObjectPK16RwPluginRegistryPv
mov eax, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr ds:[unk_c9a65c]
push ebp
mov ecx, dword ptr [edx + eax*1]
push ecx
call dword ptr [eax + 0148h]
mov ebp, dword ptr [esp + 038h]
add esp, 010h
loc_802db8:
mov eax, dword ptr [ebx + 8]
mov edx, dword ptr [ebp + 018h]
mov ecx, dword ptr [ebx + 014h]
mov edi, dword ptr [ebp + 014h]
test eax, eax
mov dword ptr [esp + 018h], edx
mov dword ptr [esp + 024h], ecx
mov dword ptr [esp + 014h], 0
jle near ptr loc_802e61
loc_802ddc:
mov eax, dword ptr [ebp + 0Ch]
cmp eax, 4
je short loc_802e14
cmp eax, 8
je short loc_802e14
cmp eax, 020h
jne short loc_802e3f
mov eax, dword ptr [ebx + 4]
xor esi, esi
test eax, eax
jle short loc_802e3f
mov ebp, edi
lea eax, [ecx + 3]
sub ebp, ecx
loc_802dfe:
mov dl, byte ptr [eax + ebp*1]
mov byte ptr [eax], dl
mov edx, dword ptr [ebx + 4]
add eax, 4
inc esi
cmp esi, edx
jl short loc_802dfe
mov edx, dword ptr [esp + 018h]
jmp short loc_802e3b
loc_802e14:
xor esi, esi
mov eax, edi
cmp dword ptr [ebx + 4], esi
jle short loc_802e3f
lea ebp, [ecx + 3]
loc_802e20:
xor ecx, ecx
add ebp, 4
mov cl, byte ptr [eax]
inc eax
inc esi
mov cl, byte ptr [edx + ecx*4 + 3]
mov byte ptr [ebp - 4], cl
mov ecx, dword ptr [ebx + 4]
cmp esi, ecx
jl short loc_802e20
mov ecx, dword ptr [esp + 024h]
loc_802e3b:
mov ebp, dword ptr [esp + 028h]
loc_802e3f:
mov eax, dword ptr [ebp + 010h]
mov esi, dword ptr [ebx + 010h]
add edi, eax
mov eax, dword ptr [esp + 014h]
add ecx, esi
mov esi, dword ptr [ebx + 8]
inc eax
mov dword ptr [esp + 024h], ecx
cmp eax, esi
mov dword ptr [esp + 014h], eax
jl near ptr loc_802ddc
loc_802e61:
pop edi
pop esi
mov eax, ebx
pop ebp
pop ebx
add esp, 010h
ret
loc_802e6b:
push 08000000Ah
mov dword ptr [esp + 01Ch], 1
call near ptr _Z8_rwerroriz
lea edx, [esp + 01Ch]
mov dword ptr [esp + 020h], eax
push edx
call near ptr _Z10RwErrorSetP7RwError
add esp, 8
loc_802e8e:
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
