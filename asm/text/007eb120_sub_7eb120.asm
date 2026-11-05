.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7eb120
public loc_7eb145
public loc_7eb150
public loc_7eb163
public loc_7eb188
public loc_7eb1ca
public loc_7eb1dc
public loc_7eb1ef
public loc_7eb214
public loc_7eb23a
.text segment byte public use32 'CODE'
sub_7eb120:
push ecx
push ebx
mov ebx, dword ptr [esp + 0Ch]
push ebp
push esi
mov esi, dword ptr [esp + 018h]
mov ebp, dword ptr [ebx + 034h]
push edi
mov edi, dword ptr [ebx + 030h]
mov eax, dword ptr [esi + 0Ch]
cmp edi, ebp
mov dword ptr [esp + 010h], eax
mov dword ptr [esp + 018h], edi
jbe short loc_7eb145
mov ebp, dword ptr [ebx + 02Ch]
loc_7eb145:
mov eax, dword ptr [esi + 010h]
sub ebp, edi
cmp ebp, eax
jbe short loc_7eb150
mov ebp, eax
loc_7eb150:
test ebp, ebp
je short loc_7eb163
cmp dword ptr [esp + 020h], -5
jne short loc_7eb163
mov dword ptr [esp + 020h], 0
loc_7eb163:
mov edx, dword ptr [esi + 014h]
sub eax, ebp
add edx, ebp
mov dword ptr [esi + 010h], eax
mov dword ptr [esi + 014h], edx
mov eax, dword ptr [ebx + 038h]
test eax, eax
je short loc_7eb188
mov ecx, dword ptr [ebx + 03Ch]
push ebp
push edi
push ecx
call eax
mov dword ptr [ebx + 03Ch], eax
add esp, 0Ch
mov dword ptr [esi + 030h], eax
loc_7eb188:
mov ecx, ebp
mov esi, edi
mov edi, dword ptr [esp + 010h]
mov edx, ecx
shr ecx, 2
rep movsd
mov eax, dword ptr [esp + 018h]
mov ecx, edx
and ecx, 3
add eax, ebp
rep movsb
mov edi, dword ptr [esp + 010h]
mov ecx, dword ptr [ebx + 02Ch]
add edi, ebp
cmp eax, ecx
mov dword ptr [esp + 010h], edi
jne near ptr loc_7eb23a
mov eax, dword ptr [ebx + 034h]
mov esi, dword ptr [ebx + 028h]
cmp eax, ecx
mov dword ptr [esp + 018h], esi
jne short loc_7eb1ca
mov dword ptr [ebx + 034h], esi
loc_7eb1ca:
mov edi, dword ptr [esp + 01Ch]
mov ebp, dword ptr [ebx + 034h]
sub ebp, esi
mov eax, dword ptr [edi + 010h]
cmp ebp, eax
jbe short loc_7eb1dc
mov ebp, eax
loc_7eb1dc:
test ebp, ebp
je short loc_7eb1ef
cmp dword ptr [esp + 020h], -5
jne short loc_7eb1ef
mov dword ptr [esp + 020h], 0
loc_7eb1ef:
mov edx, dword ptr [edi + 014h]
sub eax, ebp
add edx, ebp
mov dword ptr [edi + 010h], eax
mov dword ptr [edi + 014h], edx
mov eax, dword ptr [ebx + 038h]
test eax, eax
je short loc_7eb214
mov ecx, dword ptr [ebx + 03Ch]
push ebp
push esi
push ecx
call eax
mov dword ptr [ebx + 03Ch], eax
add esp, 0Ch
mov dword ptr [edi + 030h], eax
loc_7eb214:
mov eax, dword ptr [esp + 010h]
mov ecx, ebp
mov edx, ecx
mov edi, eax
shr ecx, 2
rep movsd
add eax, ebp
mov ecx, edx
mov dword ptr [esp + 010h], eax
mov eax, dword ptr [esp + 018h]
and ecx, 3
add eax, ebp
rep movsb
mov dword ptr [esp + 018h], eax
loc_7eb23a:
mov ecx, dword ptr [esp + 01Ch]
mov edx, dword ptr [esp + 010h]
pop edi
pop esi
mov dword ptr [ecx + 0Ch], edx
mov dword ptr [ebx + 030h], eax
mov eax, dword ptr [esp + 018h]
pop ebp
pop ebx
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
