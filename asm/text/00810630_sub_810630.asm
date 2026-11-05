.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_810630
public loc_810684
public loc_810688
public loc_810697
public loc_8106a6
public loc_8106c7
public loc_8106db
public loc_8106fa
.text segment byte public use32 'CODE'
sub_810630:
mov eax, dword ptr [esp + 4]
push ebp
push esi
push edi
test eax, eax
je near ptr loc_8106fa
mov ecx, dword ptr [esp + 01Ch]
mov edi, dword ptr [esp + 018h]
lea edx, [ecx + 4]
cmp edx, edi
ja near ptr loc_8106fa
mov edx, dword ptr [esp + 020h]
mov esi, dword ptr [esp + 024h]
cmp edx, esi
jae near ptr loc_8106fa
mov ebp, dword ptr [esp + 014h]
cmp ebp, 1
jbe near ptr loc_8106fa
dec ebp
sub ecx, edi
push ebx
mov dword ptr [esp + 014h], eax
mov dword ptr [esp + 024h], ebp
lea ebx, [eax + edi*1]
mov dword ptr [esp + 028h], ecx
jmp short loc_810688
loc_810684:
mov ecx, dword ptr [esp + 028h]
loc_810688:
mov esi, dword ptr [ecx + ebx*1]
xor eax, eax
test ebp, ebp
mov ecx, ebx
je short loc_8106db
mov dword ptr [esp + 01Ch], ebp
loc_810697:
mov edx, dword ptr [esp + 020h]
mov edx, dword ptr [ecx + edx*1]
cmp edx, esi
jae short loc_8106a6
mov esi, edx
mov eax, ecx
loc_8106a6:
mov edx, dword ptr [esp + 01Ch]
add ecx, edi
dec edx
mov dword ptr [esp + 01Ch], edx
jne short loc_810697
test eax, eax
je short loc_8106db
cmp edi, 4
jb short loc_8106db
mov ecx, dword ptr [esp + 014h]
mov edx, edi
sub ecx, eax
shr edx, 2
loc_8106c7:
mov ebp, dword ptr [eax]
mov esi, dword ptr [ecx + eax*1]
mov dword ptr [ecx + eax*1], ebp
mov dword ptr [eax], esi
add eax, 4
dec edx
jne short loc_8106c7
mov ebp, dword ptr [esp + 024h]
loc_8106db:
mov ecx, dword ptr [esp + 014h]
mov eax, dword ptr [esp + 018h]
add ecx, edi
add ebx, edi
dec eax
dec ebp
test eax, eax
mov dword ptr [esp + 014h], ecx
mov dword ptr [esp + 018h], eax
mov dword ptr [esp + 024h], ebp
jne short loc_810684
pop ebx
loc_8106fa:
pop edi
pop esi
pop ebp
ret
db 090h,090h
.text ends
end
