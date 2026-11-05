.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ColDataHeader__calculateNumberOfShadowMeshVertices:near
extern _ZN10CMemoryMgr6MallocEj:near
extern _ZN12CBoundingBoxC2Ev:near
public _ZN11CFileLoader22LoadCollisionModelVer4EPhjR9CColModelPKc
public loc_537be5
public loc_537beb
public loc_537bff
public loc_537c05
public loc_537c19
public loc_537c1f
public loc_537c33
public loc_537c39
public loc_537c4d
public loc_537c53
public loc_537c67
public loc_537c6d
public loc_537c81
public loc_537c87
public loc_537ca5
public loc_537cae
public loc_537cc5
public loc_537cc8
public loc_537cd2
.text segment byte public use32 'CODE'
_ZN11CFileLoader22LoadCollisionModelVer4EPhjR9CColModelPKc:
sub esp, 05Ch
push ebx
push ebp
push esi
push edi
lea ecx, [esp + 010h]
call near ptr _ZN12CBoundingBoxC2Ev
mov ebx, dword ptr [esp + 078h]
mov esi, dword ptr [esp + 070h]
mov ebp, dword ptr [esp + 074h]
mov ecx, 017h
lea edi, [esp + 010h]
rep movsd
mov ecx, dword ptr [esp + 028h]
mov edx, dword ptr [esp + 02Ch]
lea eax, [ebx + 018h]
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 030h]
mov dword ptr [eax + 4], edx
mov edx, dword ptr [esp + 034h]
mov dword ptr [eax + 8], ecx
mov dword ptr [eax + 0Ch], edx
mov al, byte ptr [esp + 040h]
mov ecx, 6
lea esi, [esp + 010h]
mov edi, ebx
rep movsd
mov cl, byte ptr [ebx + 029h]
shr al, 1
xor al, cl
and al, 1
sub ebp, 05Ch
xor cl, al
test ebp, ebp
mov byte ptr [ebx + 029h], cl
je near ptr loc_537cd2
lea ecx, [ebp + 030h]
push 0
push ecx
call near ptr _ZN10CMemoryMgr6MallocEj
mov esi, dword ptr [esp + 078h]
mov dword ptr [ebx + 02Ch], eax
mov ecx, ebp
mov edx, ecx
shr ecx, 2
add esi, 05Ch
lea edi, [eax + 030h]
rep movsd
mov ecx, edx
and ecx, 3
rep movsb
mov dx, word ptr [esp + 040h]
mov ecx, dword ptr [ebx + 02Ch]
mov word ptr [ecx], dx
mov dx, word ptr [esp + 042h]
mov ecx, dword ptr [ebx + 02Ch]
mov word ptr [ecx + 2], dx
mov dl, byte ptr [esp + 046h]
mov ecx, dword ptr [ebx + 02Ch]
mov byte ptr [ecx + 6], dl
mov dx, word ptr [esp + 044h]
mov ecx, dword ptr [ebx + 02Ch]
mov word ptr [ecx + 4], dx
mov ecx, dword ptr [ebx + 02Ch]
and byte ptr [ecx + 7], 0FEh
mov cl, byte ptr [esp + 048h]
mov esi, dword ptr [ebx + 02Ch]
mov dl, byte ptr [esi + 7]
shr cl, 2
xor cl, dl
and cl, 2
xor dl, cl
mov byte ptr [esi + 7], dl
mov ecx, dword ptr [esp + 064h]
mov edx, dword ptr [ebx + 02Ch]
mov dword ptr [edx + 020h], ecx
mov ecx, dword ptr [esp + 04Ch]
xor edi, edi
add esp, 8
cmp ecx, edi
je short loc_537be5
lea edx, [ecx + eax*1 - 048h]
mov ecx, dword ptr [ebx + 02Ch]
mov dword ptr [ecx + 8], edx
jmp short loc_537beb
loc_537be5:
mov edx, dword ptr [ebx + 02Ch]
mov dword ptr [edx + 8], edi
loc_537beb:
mov ecx, dword ptr [esp + 048h]
cmp ecx, edi
je short loc_537bff
mov edx, dword ptr [ebx + 02Ch]
lea ecx, [ecx + eax*1 - 048h]
mov dword ptr [edx + 0Ch], ecx
jmp short loc_537c05
loc_537bff:
mov ecx, dword ptr [ebx + 02Ch]
mov dword ptr [ecx + 0Ch], edi
loc_537c05:
mov ecx, dword ptr [esp + 04Ch]
cmp ecx, edi
je short loc_537c19
lea edx, [ecx + eax*1 - 048h]
mov ecx, dword ptr [ebx + 02Ch]
mov dword ptr [ecx + 010h], edx
jmp short loc_537c1f
loc_537c19:
mov edx, dword ptr [ebx + 02Ch]
mov dword ptr [edx + 010h], edi
loc_537c1f:
mov ecx, dword ptr [esp + 050h]
cmp ecx, edi
je short loc_537c33
mov edx, dword ptr [ebx + 02Ch]
lea ecx, [ecx + eax*1 - 048h]
mov dword ptr [edx + 014h], ecx
jmp short loc_537c39
loc_537c33:
mov ecx, dword ptr [ebx + 02Ch]
mov dword ptr [ecx + 014h], edi
loc_537c39:
mov ecx, dword ptr [esp + 054h]
cmp ecx, edi
je short loc_537c4d
lea edx, [ecx + eax*1 - 048h]
mov ecx, dword ptr [ebx + 02Ch]
mov dword ptr [ecx + 018h], edx
jmp short loc_537c53
loc_537c4d:
mov edx, dword ptr [ebx + 02Ch]
mov dword ptr [edx + 018h], edi
loc_537c53:
mov ecx, dword ptr [esp + 060h]
cmp ecx, edi
je short loc_537c67
mov edx, dword ptr [ebx + 02Ch]
lea ecx, [ecx + eax*1 - 048h]
mov dword ptr [edx + 028h], ecx
jmp short loc_537c6d
loc_537c67:
mov ecx, dword ptr [ebx + 02Ch]
mov dword ptr [ecx + 028h], edi
loc_537c6d:
mov ecx, dword ptr [esp + 064h]
cmp ecx, edi
je short loc_537c81
lea edx, [ecx + eax*1 - 048h]
mov eax, dword ptr [ebx + 02Ch]
mov dword ptr [eax + 02Ch], edx
jmp short loc_537c87
loc_537c81:
mov ecx, dword ptr [ebx + 02Ch]
mov dword ptr [ecx + 02Ch], edi
loc_537c87:
cmp dword ptr [esp + 064h], edi
mov cl, 4
je short loc_537ca5
cmp dword ptr [esp + 060h], edi
je short loc_537ca5
cmp dword ptr [esp + 05Ch], edi
jle short loc_537ca5
mov eax, dword ptr [ebx + 02Ch]
mov dl, byte ptr [eax + 7]
or dl, cl
jmp short loc_537cae
loc_537ca5:
mov eax, dword ptr [ebx + 02Ch]
mov dl, byte ptr [eax + 7]
and dl, 0FBh
loc_537cae:
mov byte ptr [eax + 7], dl
mov esi, dword ptr [ebx + 02Ch]
test byte ptr [esi + 7], cl
je short loc_537cc5
mov ecx, esi
call near ptr ColDataHeader__calculateNumberOfShadowMeshVertices
mov dword ptr [esi + 024h], eax
jmp short loc_537cc8
loc_537cc5:
mov dword ptr [esi + 024h], edi
loc_537cc8:
mov edx, dword ptr [ebx + 02Ch]
mov dword ptr [edx + 01Ch], edi
or byte ptr [ebx + 029h], 2
loc_537cd2:
pop edi
pop esi
pop ebp
pop ebx
add esp, 05Ch
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
