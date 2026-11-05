.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Znwj:near
extern sub_781f55:near
extern sub_7831ba:near
public sub_783409
public loc_783424
public loc_783426
public loc_783467
public loc_78346b
public loc_78347e
public loc_783480
.text segment byte public use32 'CODE'
sub_783409:
push ebx
push ebp
push 040h
mov ebx, ecx
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_783424
mov ecx, eax
call near ptr sub_7831ba
mov ebp, eax
jmp short loc_783426
loc_783424:
xor ebp, ebp
loc_783426:
test ebp, ebp
je short loc_783467
push esi
push edi
lea eax, [ebx + 010h]
lea edi, [ebp + 010h]
mov esi, eax
movsd
movsd
movsd
movsd
push 8
pop ecx
lea esi, [ebx + 020h]
lea edi, [ebp + 020h]
rep movsd
cmp dword ptr [eax], 4
pop edi
pop esi
jne short loc_78346b
mov eax, dword ptr [ebx + 018h]
test eax, eax
je short loc_78346b
push eax
call near ptr sub_781f55
test eax, eax
mov dword ptr [ebx + 018h], eax
jne short loc_78346b
mov eax, dword ptr [ebp]
push 1
mov ecx, ebp
call dword ptr [eax]
loc_783467:
xor eax, eax
jmp short loc_783480
loc_78346b:
cmp dword ptr [ebx + 010h], 5
jne short loc_78347e
mov ebx, dword ptr [ebx + 018h]
test ebx, ebx
je short loc_78347e
mov eax, dword ptr [ebx]
push ebx
call dword ptr [eax + 4]
loc_78347e:
mov eax, ebp
loc_783480:
pop ebp
pop ebx
ret
.text ends
end
