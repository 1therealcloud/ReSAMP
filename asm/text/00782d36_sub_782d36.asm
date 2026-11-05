.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Znwj:near
extern sub_782b9f:near
public sub_782d36
public loc_782d51
public loc_782d53
public loc_782d8c
public loc_782d9f
public loc_782db2
public loc_782dc5
public loc_782dd8
public loc_782df0
public loc_782df8
public loc_782dfc
public loc_782e17
public loc_782e19
.text segment byte public use32 'CODE'
sub_782d36:
push ebx
push esi
push 03Ch
mov esi, ecx
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_782d51
mov ecx, eax
call near ptr sub_782b9f
mov ebx, eax
jmp short loc_782d53
loc_782d51:
xor ebx, ebx
loc_782d53:
test ebx, ebx
je near ptr loc_782df8
mov eax, dword ptr [esi + 010h]
mov dword ptr [ebx + 010h], eax
mov eax, dword ptr [esi + 014h]
mov dword ptr [ebx + 014h], eax
mov eax, dword ptr [esi + 018h]
mov dword ptr [ebx + 018h], eax
mov eax, dword ptr [esi + 01Ch]
mov dword ptr [ebx + 01Ch], eax
mov eax, dword ptr [esi + 034h]
mov dword ptr [ebx + 034h], eax
mov ecx, dword ptr [esi + 020h]
test ecx, ecx
je short loc_782d8c
mov eax, dword ptr [ecx]
call dword ptr [eax + 8]
test eax, eax
mov dword ptr [ebx + 020h], eax
je short loc_782df0
loc_782d8c:
mov ecx, dword ptr [esi + 024h]
test ecx, ecx
je short loc_782d9f
mov eax, dword ptr [ecx]
call dword ptr [eax + 8]
test eax, eax
mov dword ptr [ebx + 024h], eax
je short loc_782df0
loc_782d9f:
mov ecx, dword ptr [esi + 028h]
test ecx, ecx
je short loc_782db2
mov eax, dword ptr [ecx]
call dword ptr [eax + 8]
test eax, eax
mov dword ptr [ebx + 028h], eax
je short loc_782df0
loc_782db2:
mov ecx, dword ptr [esi + 02Ch]
test ecx, ecx
je short loc_782dc5
mov eax, dword ptr [ecx]
call dword ptr [eax + 8]
test eax, eax
mov dword ptr [ebx + 02Ch], eax
je short loc_782df0
loc_782dc5:
mov ecx, dword ptr [esi + 030h]
test ecx, ecx
je short loc_782dd8
mov eax, dword ptr [ecx]
call dword ptr [eax + 8]
test eax, eax
mov dword ptr [ebx + 030h], eax
je short loc_782df0
loc_782dd8:
mov eax, dword ptr [esi + 034h]
test eax, eax
je short loc_782e17
shl eax, 2
push eax
call near ptr _Znwj
test eax, eax
pop ecx
mov dword ptr [ebx + 038h], eax
jne short loc_782dfc
loc_782df0:
mov eax, dword ptr [ebx]
push 1
mov ecx, ebx
call dword ptr [eax]
loc_782df8:
xor eax, eax
jmp short loc_782e19
loc_782dfc:
mov ecx, dword ptr [esi + 034h]
mov esi, dword ptr [esi + 038h]
shl ecx, 2
push edi
mov edi, eax
mov eax, ecx
shr ecx, 2
rep movsd
mov ecx, eax
and ecx, 3
rep movsb
pop edi
loc_782e17:
mov eax, ebx
loc_782e19:
pop esi
pop ebx
ret
.text ends
end
