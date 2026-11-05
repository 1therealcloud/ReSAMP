.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _IdentityMatrix:byte
extern _RwEngineInstance:byte
extern __RwD3DDevice:byte
extern unk_c97c68:byte
extern unk_c97c70:byte
extern unk_c98080:byte
public _RwD3D9SetTransform
public loc_7fa3bc
public loc_7fa3da
public loc_7fa3e1
public loc_7fa402
public loc_7fa44b
public loc_7fa45d
public loc_7fa475
public loc_7fa47c
public loc_7fa49d
public loc_7fa4d9
.text segment byte public use32 'CODE'
_RwD3D9SetTransform:
push ebp
mov ebp, esp
push ecx
push esi
mov esi, dword ptr [ebp + 0Ch]
push edi
mov edi, dword ptr [ebp + 8]
test esi, esi
mov edx, dword ptr [edi*4 + unk_c97c70]
je near ptr loc_7fa44b
test edx, edx
je short loc_7fa3e1
mov ecx, edx
mov eax, esi
mov dword ptr [ebp - 4], 010h
sub ecx, esi
loc_7fa3bc:
mov edi, dword ptr [ecx + eax*1]
cmp edi, dword ptr [eax]
jne short loc_7fa3da
mov edi, dword ptr [ebp - 4]
add eax, 4
dec edi
mov dword ptr [ebp - 4], edi
jne short loc_7fa3bc
pop edi
mov eax, 1
pop esi
mov esp, ebp
pop ebp
ret
loc_7fa3da:
mov edi, dword ptr [ebp + 8]
test edx, edx
jne short loc_7fa402
loc_7fa3e1:
mov eax, dword ptr ds:[unk_c98080]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 030411h
push eax
call dword ptr [ecx + 0144h]
add esp, 8
mov dword ptr [edi*4 + unk_c97c70], eax
loc_7fa402:
mov edi, dword ptr [edi*4 + unk_c97c70]
mov ecx, 010h
rep movsd
mov eax, dword ptr ds:[__RwD3DDevice]
mov ecx, dword ptr [ebp + 0Ch]
mov esi, dword ptr [ebp + 8]
push ecx
mov edx, dword ptr [eax]
push esi
push eax
call dword ptr [edx + 0B0h]
cmp esi, 0100h
jne near ptr loc_7fa4d9
xor edx, edx
pop edi
test eax, eax
setge dl
mov dword ptr ds:[unk_c97c68], 0
mov eax, edx
pop esi
mov esp, ebp
pop ebp
ret
loc_7fa44b:
test edx, edx
je short loc_7fa47c
mov eax, offset _IdentityMatrix
mov ecx, edx
mov esi, 010h
sub ecx, eax
loc_7fa45d:
mov edi, dword ptr [ecx + eax*1]
cmp edi, dword ptr [eax]
jne short loc_7fa475
add eax, 4
dec esi
jne short loc_7fa45d
pop edi
mov eax, 1
pop esi
mov esp, ebp
pop ebp
ret
loc_7fa475:
mov edi, dword ptr [ebp + 8]
test edx, edx
jne short loc_7fa49d
loc_7fa47c:
mov edx, dword ptr ds:[unk_c98080]
mov eax, dword ptr ds:[_RwEngineInstance]
push 030411h
push edx
call dword ptr [eax + 0144h]
add esp, 8
mov dword ptr [edi*4 + unk_c97c70], eax
loc_7fa49d:
mov edi, dword ptr [edi*4 + unk_c97c70]
mov ecx, 010h
mov esi, offset _IdentityMatrix
push offset _IdentityMatrix
rep movsd
mov eax, dword ptr ds:[__RwD3DDevice]
mov esi, dword ptr [ebp + 8]
push esi
push eax
mov ecx, dword ptr [eax]
call dword ptr [ecx + 0B0h]
cmp esi, 0100h
jne short loc_7fa4d9
mov dword ptr ds:[unk_c97c68], 1
loc_7fa4d9:
xor edx, edx
pop edi
test eax, eax
setge dl
mov eax, edx
pop esi
mov esp, ebp
pop ebp
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
