.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CMemoryMgr6MallocEj:near
extern _ZN12CBoundingBoxC2Ev:near
public _ZN11CFileLoader22LoadCollisionModelVer2EPhjR9CColModelPKc
public loc_537fec
public loc_537ff2
public loc_538006
public loc_53800c
public loc_538020
public loc_538026
public loc_53803a
public loc_538040
public loc_538054
public loc_53805a
public loc_53807d
.text segment byte public use32 'CODE'
_ZN11CFileLoader22LoadCollisionModelVer2EPhjR9CColModelPKc:
sub esp, 04Ch
push ebx
push esi
push edi
lea ecx, [esp + 0Ch]
call near ptr _ZN12CBoundingBoxC2Ev
mov ebx, dword ptr [esp + 064h]
mov esi, dword ptr [esp + 05Ch]
mov eax, dword ptr [esp + 060h]
mov ecx, 013h
lea edi, [esp + 0Ch]
rep movsd
mov edx, dword ptr [esp + 024h]
lea ecx, [ebx + 018h]
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 028h]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [esp + 02Ch]
mov dword ptr [ecx + 8], edx
mov edx, dword ptr [esp + 030h]
mov dword ptr [ecx + 0Ch], edx
mov dl, byte ptr [ebx + 029h]
mov ecx, 6
lea esi, [esp + 0Ch]
mov edi, ebx
rep movsd
mov cl, byte ptr [esp + 03Ch]
shr cl, 1
xor cl, dl
and cl, 1
sub eax, 04Ch
xor dl, cl
test eax, eax
mov dword ptr [esp + 060h], eax
mov byte ptr [ebx + 029h], dl
je near ptr loc_53807d
push ebp
add eax, 030h
push 0
push eax
call near ptr _ZN10CMemoryMgr6MallocEj
mov ecx, dword ptr [esp + 06Ch]
mov esi, dword ptr [esp + 068h]
mov edx, ecx
mov ebp, eax
mov dword ptr [ebx + 02Ch], ebp
shr ecx, 2
add esi, 04Ch
lea edi, [ebp + 030h]
rep movsd
mov ecx, edx
and ecx, 3
rep movsb
mov eax, dword ptr [ebx + 02Ch]
mov cx, word ptr [esp + 040h]
mov word ptr [eax], cx
mov edx, dword ptr [ebx + 02Ch]
mov ax, word ptr [esp + 042h]
mov word ptr [edx + 2], ax
mov ecx, dword ptr [ebx + 02Ch]
mov dl, byte ptr [esp + 046h]
mov byte ptr [ecx + 6], dl
mov cx, word ptr [esp + 044h]
mov eax, dword ptr [ebx + 02Ch]
mov word ptr [eax + 4], cx
mov eax, dword ptr [ebx + 02Ch]
and byte ptr [eax + 7], 0FEh
mov eax, dword ptr [ebx + 02Ch]
mov cl, byte ptr [eax + 7]
mov dl, 0FBh
and cl, dl
mov byte ptr [eax + 7], cl
mov al, byte ptr [esp + 048h]
mov ecx, dword ptr [ebx + 02Ch]
shr al, 2
xor al, byte ptr [ecx + 7]
add esp, 8
and al, 2
xor byte ptr [ecx + 7], al
mov eax, dword ptr [esp + 044h]
xor ecx, ecx
cmp eax, ecx
je short loc_537fec
mov esi, dword ptr [ebx + 02Ch]
lea eax, [eax + ebp*1 - 038h]
mov dword ptr [esi + 8], eax
jmp short loc_537ff2
loc_537fec:
mov eax, dword ptr [ebx + 02Ch]
mov dword ptr [eax + 8], ecx
loc_537ff2:
mov eax, dword ptr [esp + 048h]
cmp eax, ecx
je short loc_538006
mov esi, dword ptr [ebx + 02Ch]
lea eax, [eax + ebp*1 - 038h]
mov dword ptr [esi + 0Ch], eax
jmp short loc_53800c
loc_538006:
mov eax, dword ptr [ebx + 02Ch]
mov dword ptr [eax + 0Ch], ecx
loc_53800c:
mov eax, dword ptr [esp + 04Ch]
cmp eax, ecx
je short loc_538020
mov esi, dword ptr [ebx + 02Ch]
lea eax, [eax + ebp*1 - 038h]
mov dword ptr [esi + 010h], eax
jmp short loc_538026
loc_538020:
mov eax, dword ptr [ebx + 02Ch]
mov dword ptr [eax + 010h], ecx
loc_538026:
mov eax, dword ptr [esp + 050h]
cmp eax, ecx
je short loc_53803a
mov esi, dword ptr [ebx + 02Ch]
lea eax, [eax + ebp*1 - 038h]
mov dword ptr [esi + 014h], eax
jmp short loc_538040
loc_53803a:
mov eax, dword ptr [ebx + 02Ch]
mov dword ptr [eax + 014h], ecx
loc_538040:
mov eax, dword ptr [esp + 054h]
cmp eax, ecx
je short loc_538054
mov esi, dword ptr [ebx + 02Ch]
lea eax, [eax + ebp*1 - 038h]
mov dword ptr [esi + 018h], eax
jmp short loc_53805a
loc_538054:
mov eax, dword ptr [ebx + 02Ch]
mov dword ptr [eax + 018h], ecx
loc_53805a:
mov eax, dword ptr [ebx + 02Ch]
mov dword ptr [eax + 01Ch], ecx
mov eax, dword ptr [ebx + 02Ch]
and byte ptr [eax + 7], dl
mov edx, dword ptr [ebx + 02Ch]
mov dword ptr [edx + 028h], ecx
mov eax, dword ptr [ebx + 02Ch]
mov dword ptr [eax + 02Ch], ecx
mov edx, dword ptr [ebx + 02Ch]
mov dword ptr [edx + 024h], ecx
or byte ptr [ebx + 029h], 2
pop ebp
loc_53807d:
pop edi
pop esi
pop ebx
add esp, 04Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
