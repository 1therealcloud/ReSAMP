.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7892a0
public loc_7892c1
public loc_7892c9
public loc_7892d0
public loc_7892f9
public loc_789320
public loc_789329
public loc_789337
public loc_78934b
public loc_789356
public loc_789377
.text segment byte public use32 'CODE'
sub_7892a0:
push ebp
mov ebp, esp
sub esp, 020h
cmp dword ptr [ebp + 014h], 0
mov edx, dword ptr [ebp + 010h]
push esi
mov dword ptr [ebp - 8], ecx
mov ecx, dword ptr [ebp + 0Ch]
push edi
je near ptr loc_78934b
xor eax, eax
test edx, edx
jbe short loc_7892c9
loc_7892c1:
mov dword ptr [ecx + eax*4], eax
inc eax
cmp eax, edx
jb short loc_7892c1
loc_7892c9:
xor eax, eax
test edx, edx
jbe short loc_78934b
push ebx
loc_7892d0:
mov edi, dword ptr [ebp - 8]
mov ebx, dword ptr [edi + 014h]
mov edi, dword ptr [ebp + 8]
lea edx, [ecx + eax*4]
mov esi, dword ptr [edx]
mov edi, dword ptr [edi + esi*4]
mov edi, dword ptr [ebx + edi*4]
mov edi, dword ptr [edi + 0Ch]
mov dword ptr [ebp - 4], eax
inc eax
cmp eax, dword ptr [ebp + 010h]
mov dword ptr [ebp + 0Ch], edi
mov dword ptr [ebp - 010h], eax
mov dword ptr [ebp + 014h], eax
jae short loc_789337
loc_7892f9:
mov eax, dword ptr [ebp + 014h]
mov eax, dword ptr [ecx + eax*4]
mov edi, dword ptr [ebp + 8]
mov eax, dword ptr [edi + eax*4]
mov eax, dword ptr [ebx + eax*4]
mov eax, dword ptr [eax + 0Ch]
cmp eax, dword ptr [ebp + 0Ch]
mov dword ptr [ebp - 0Ch], eax
jb short loc_789320
jne short loc_789329
mov eax, dword ptr [ebp + 014h]
cmp eax, dword ptr [ebp - 4]
jae short loc_789329
mov eax, dword ptr [ebp - 0Ch]
loc_789320:
mov edi, dword ptr [ebp + 014h]
mov dword ptr [ebp - 4], edi
mov dword ptr [ebp + 0Ch], eax
loc_789329:
inc dword ptr [ebp + 014h]
mov eax, dword ptr [ebp + 014h]
cmp eax, dword ptr [ebp + 010h]
jb short loc_7892f9
mov eax, dword ptr [ebp - 010h]
loc_789337:
mov edi, dword ptr [ebp - 4]
lea ebx, [ecx + edi*4]
mov edi, dword ptr [ebx]
mov dword ptr [edx], edi
mov edx, dword ptr [ebp + 010h]
cmp eax, edx
mov dword ptr [ebx], esi
jb short loc_7892d0
pop ebx
loc_78934b:
xor eax, eax
test edx, edx
jbe short loc_789377
lea esi, [ebp - 020h]
sub ecx, esi
loc_789356:
mov edi, dword ptr [ebp + 8]
lea esi, [ecx + eax*4]
mov esi, dword ptr [ebp + esi*1 - 020h]
mov esi, dword ptr [edi + esi*4]
mov dword ptr [ebp + eax*4 - 020h], esi
inc eax
cmp eax, edx
jb short loc_789356
test edx, edx
jbe short loc_789377
mov ecx, edx
lea esi, [ebp - 020h]
rep movsd
loc_789377:
pop edi
xor eax, eax
pop esi
leave
ret 010h
.text ends
end
