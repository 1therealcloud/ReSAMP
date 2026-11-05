.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ColDataHeader__calculateNumberOfShadowMeshVertices:near
extern _ZN10CMemoryMgr6MallocEj:near
extern _ZN12CBoundingBoxC2Ev:near
public _ZN11CFileLoader22LoadCollisionModelVer3EPhjR9CColModelPKc
public loc_537de5
public loc_537deb
public loc_537dff
public loc_537e05
public loc_537e19
public loc_537e1f
public loc_537e33
public loc_537e39
public loc_537e4d
public loc_537e53
public loc_537e67
public loc_537e6d
public loc_537e81
public loc_537e87
public loc_537ea5
public loc_537eae
public loc_537ec5
public loc_537ec8
public loc_537ed2
.text segment byte public use32 'CODE'
_ZN11CFileLoader22LoadCollisionModelVer3EPhjR9CColModelPKc:
sub esp, 058h
push ebx
push ebp
push esi
push edi
lea ecx, [esp + 010h]
call near ptr _ZN12CBoundingBoxC2Ev
mov ebx, dword ptr [esp + 074h]
mov esi, dword ptr [esp + 06Ch]
mov ebp, dword ptr [esp + 070h]
mov ecx, 016h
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
sub ebp, 058h
xor cl, al
test ebp, ebp
mov byte ptr [ebx + 029h], cl
je near ptr loc_537ed2
lea ecx, [ebp + 030h]
push 0
push ecx
call near ptr _ZN10CMemoryMgr6MallocEj
mov esi, dword ptr [esp + 074h]
mov dword ptr [ebx + 02Ch], eax
mov ecx, ebp
mov edx, ecx
shr ecx, 2
add esi, 058h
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
je short loc_537de5
lea edx, [ecx + eax*1 - 044h]
mov ecx, dword ptr [ebx + 02Ch]
mov dword ptr [ecx + 8], edx
jmp short loc_537deb
loc_537de5:
mov edx, dword ptr [ebx + 02Ch]
mov dword ptr [edx + 8], edi
loc_537deb:
mov ecx, dword ptr [esp + 048h]
cmp ecx, edi
je short loc_537dff
mov edx, dword ptr [ebx + 02Ch]
lea ecx, [ecx + eax*1 - 044h]
mov dword ptr [edx + 0Ch], ecx
jmp short loc_537e05
loc_537dff:
mov ecx, dword ptr [ebx + 02Ch]
mov dword ptr [ecx + 0Ch], edi
loc_537e05:
mov ecx, dword ptr [esp + 04Ch]
cmp ecx, edi
je short loc_537e19
lea edx, [ecx + eax*1 - 044h]
mov ecx, dword ptr [ebx + 02Ch]
mov dword ptr [ecx + 010h], edx
jmp short loc_537e1f
loc_537e19:
mov edx, dword ptr [ebx + 02Ch]
mov dword ptr [edx + 010h], edi
loc_537e1f:
mov ecx, dword ptr [esp + 050h]
cmp ecx, edi
je short loc_537e33
mov edx, dword ptr [ebx + 02Ch]
lea ecx, [ecx + eax*1 - 044h]
mov dword ptr [edx + 014h], ecx
jmp short loc_537e39
loc_537e33:
mov ecx, dword ptr [ebx + 02Ch]
mov dword ptr [ecx + 014h], edi
loc_537e39:
mov ecx, dword ptr [esp + 054h]
cmp ecx, edi
je short loc_537e4d
lea edx, [ecx + eax*1 - 044h]
mov ecx, dword ptr [ebx + 02Ch]
mov dword ptr [ecx + 018h], edx
jmp short loc_537e53
loc_537e4d:
mov edx, dword ptr [ebx + 02Ch]
mov dword ptr [edx + 018h], edi
loc_537e53:
mov ecx, dword ptr [esp + 060h]
cmp ecx, edi
je short loc_537e67
mov edx, dword ptr [ebx + 02Ch]
lea ecx, [ecx + eax*1 - 044h]
mov dword ptr [edx + 028h], ecx
jmp short loc_537e6d
loc_537e67:
mov ecx, dword ptr [ebx + 02Ch]
mov dword ptr [ecx + 028h], edi
loc_537e6d:
mov ecx, dword ptr [esp + 064h]
cmp ecx, edi
je short loc_537e81
lea edx, [ecx + eax*1 - 044h]
mov eax, dword ptr [ebx + 02Ch]
mov dword ptr [eax + 02Ch], edx
jmp short loc_537e87
loc_537e81:
mov ecx, dword ptr [ebx + 02Ch]
mov dword ptr [ecx + 02Ch], edi
loc_537e87:
cmp dword ptr [esp + 064h], edi
mov cl, 4
je short loc_537ea5
cmp dword ptr [esp + 060h], edi
je short loc_537ea5
cmp dword ptr [esp + 05Ch], edi
jle short loc_537ea5
mov eax, dword ptr [ebx + 02Ch]
mov dl, byte ptr [eax + 7]
or dl, cl
jmp short loc_537eae
loc_537ea5:
mov eax, dword ptr [ebx + 02Ch]
mov dl, byte ptr [eax + 7]
and dl, 0FBh
loc_537eae:
mov byte ptr [eax + 7], dl
mov esi, dword ptr [ebx + 02Ch]
test byte ptr [esi + 7], cl
je short loc_537ec5
mov ecx, esi
call near ptr ColDataHeader__calculateNumberOfShadowMeshVertices
mov dword ptr [esi + 024h], eax
jmp short loc_537ec8
loc_537ec5:
mov dword ptr [esi + 024h], edi
loc_537ec8:
mov edx, dword ptr [ebx + 02Ch]
mov dword ptr [edx + 01Ch], edi
or byte ptr [ebx + 029h], 2
loc_537ed2:
pop edi
pop esi
pop ebp
pop ebx
add esp, 058h
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
