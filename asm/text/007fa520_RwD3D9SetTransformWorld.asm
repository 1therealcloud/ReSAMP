.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _IdentityMatrix:byte
extern __RwD3DDevice:byte
extern unk_8e24d0:byte
extern unk_8e24d4:byte
extern unk_8e24d8:byte
extern unk_8e24e0:byte
extern unk_8e24e4:byte
extern unk_8e24e8:byte
extern unk_8e24f0:byte
extern unk_8e24f4:byte
extern unk_8e24f8:byte
extern unk_8e2500:byte
extern unk_8e2504:byte
extern unk_8e2508:byte
extern unk_c97c68:byte
extern unk_c98070:byte
public _RwD3D9SetTransformWorld
public loc_7fa5c5
public loc_7fa5d2
public loc_7fa5db
public loc_7fa616
.text segment byte public use32 'CODE'
_RwD3D9SetTransformWorld:
push ebp
mov ebp, esp
mov eax, dword ptr [ebp + 8]
push esi
test eax, eax
push edi
je near ptr loc_7fa616
test dword ptr [eax + 0Ch], 020000h
jne near ptr loc_7fa616
mov ecx, dword ptr [eax]
mov edi, dword ptr ds:[unk_c98070]
mov dword ptr ds:[unk_8e24d0], ecx
mov edx, dword ptr [eax + 4]
mov dword ptr ds:[unk_8e24d4], edx
mov ecx, dword ptr [eax + 8]
mov dword ptr ds:[unk_8e24d8], ecx
mov edx, dword ptr [eax + 010h]
mov dword ptr ds:[unk_8e24e0], edx
mov ecx, dword ptr [eax + 014h]
mov dword ptr ds:[unk_8e24e4], ecx
mov edx, dword ptr [eax + 018h]
mov dword ptr ds:[unk_8e24e8], edx
mov ecx, dword ptr [eax + 020h]
mov dword ptr ds:[unk_8e24f0], ecx
mov edx, dword ptr [eax + 024h]
mov dword ptr ds:[unk_8e24f4], edx
mov ecx, dword ptr [eax + 028h]
mov dword ptr ds:[unk_8e24f8], ecx
mov edx, dword ptr [eax + 030h]
mov dword ptr ds:[unk_8e2500], edx
mov ecx, dword ptr [eax + 034h]
mov dword ptr ds:[unk_8e2504], ecx
mov edx, dword ptr [eax + 038h]
mov eax, dword ptr ds:[unk_c97c68]
mov dword ptr ds:[unk_8e2508], edx
test eax, eax
jne short loc_7fa5db
mov eax, offset unk_8e24d0
mov ecx, edi
mov edx, 010h
sub ecx, eax
loc_7fa5c5:
mov esi, dword ptr [ecx + eax*1]
cmp esi, dword ptr [eax]
jne short loc_7fa5db
add eax, 4
dec edx
jne short loc_7fa5c5
loc_7fa5d2:
pop edi
mov eax, 1
pop esi
pop ebp
ret
loc_7fa5db:
mov ecx, 010h
mov esi, offset unk_8e24d0
rep movsd
mov eax, dword ptr ds:[__RwD3DDevice]
push offset unk_8e24d0
push 0100h
push eax
mov ecx, dword ptr [eax]
call dword ptr [ecx + 0B0h]
xor edx, edx
pop edi
test eax, eax
setge dl
mov dword ptr ds:[unk_c97c68], 0
mov eax, edx
pop esi
pop ebp
ret
loc_7fa616:
mov eax, dword ptr ds:[unk_c97c68]
test eax, eax
jne short loc_7fa5d2
mov edi, dword ptr ds:[unk_c98070]
mov ecx, 010h
mov esi, offset _IdentityMatrix
push offset _IdentityMatrix
rep movsd
mov eax, dword ptr ds:[__RwD3DDevice]
push 0100h
push eax
mov ecx, dword ptr [eax]
call dword ptr [ecx + 0B0h]
xor edx, edx
pop edi
test eax, eax
setge dl
mov dword ptr ds:[unk_c97c68], 1
mov eax, edx
pop esi
pop ebp
ret
.text ends
end
