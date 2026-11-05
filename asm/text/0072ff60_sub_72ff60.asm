.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_72ff60
public loc_72ff74
public loc_72ffb7
public loc_72ffbb
public loc_72ffc7
public loc_72ffe1
.text segment byte public use32 'CODE'
sub_72ff60:
sub esp, 020h
push ebx
push ebp
push esi
mov ebx, ecx
push edi
mov edi, dword ptr [ebx + 014h]
test edi, edi
je short loc_72ffbb
mov ebp, dword ptr [esp + 040h]
loc_72ff74:
mov eax, dword ptr [ebx + 018h]
mov esi, dword ptr [eax + edi*4 - 4]
mov ecx, dword ptr [esi]
dec edi
push esi
call dword ptr [ecx + 034h]
dec eax
neg eax
sbb eax, eax
inc eax
cmp eax, ebp
jne short loc_72ffb7
mov edx, dword ptr [esi]
lea eax, [esp + 010h]
push eax
push 0
push esi
call dword ptr [edx + 044h]
mov ecx, dword ptr [esp + 034h]
cmp dword ptr [esp + 010h], ecx
jne short loc_72ffb7
mov edx, dword ptr [esp + 038h]
cmp dword ptr [esp + 028h], edx
jne short loc_72ffb7
mov eax, dword ptr [esp + 03Ch]
cmp dword ptr [esp + 02Ch], eax
je short loc_72ffc7
loc_72ffb7:
test edi, edi
jne short loc_72ff74
loc_72ffbb:
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
add esp, 020h
ret 010h
loc_72ffc7:
mov edx, dword ptr [ebx + 014h]
dec edx
mov eax, edx
test eax, eax
mov dword ptr [ebx + 014h], edx
jle short loc_72ffe1
cmp eax, edi
je short loc_72ffe1
mov ebx, dword ptr [ebx + 018h]
mov ecx, dword ptr [ebx + eax*4]
mov dword ptr [ebx + edi*4], ecx
loc_72ffe1:
pop edi
mov eax, esi
pop esi
pop ebp
pop ebx
add esp, 020h
ret 010h
db 090h,090h,090h
.text ends
end
