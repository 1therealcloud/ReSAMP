.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_789901
public loc_789911
public loc_789928
public loc_78992e
public loc_789938
public loc_78993a
public loc_78994e
public loc_789967
public loc_78996e
public loc_789987
public loc_789992
.text segment byte public use32 'CODE'
sub_789901:
push ebp
mov ebp, esp
push ecx
push ebx
push esi
push edi
xor ebx, ebx
xor edi, edi
cmp dword ptr [ecx + 8], ebx
jbe short loc_78992e
loc_789911:
mov eax, dword ptr [ecx + 014h]
mov edx, dword ptr [eax + edi*4]
mov esi, dword ptr [edx + 4]
cmp esi, -1
je short loc_789928
mov eax, dword ptr [eax + esi*4]
mov eax, dword ptr [eax + 01Ch]
mov dword ptr [edx + 4], eax
loc_789928:
inc edi
cmp edi, dword ptr [ecx + 8]
jb short loc_789911
loc_78992e:
cmp dword ptr [ecx + 0Ch], ebx
mov dword ptr [ebp - 4], ebx
jbe short loc_789992
jmp short loc_78993a
loc_789938:
xor ebx, ebx
loc_78993a:
mov eax, dword ptr [ecx + 018h]
mov edx, dword ptr [ebp - 4]
mov eax, dword ptr [eax + edx*4]
cmp dword ptr [eax], ebx
je short loc_789987
xor edi, edi
cmp dword ptr [eax + 4], ebx
jbe short loc_789967
loc_78994e:
mov edx, dword ptr [eax + 8]
mov ebx, dword ptr [ecx + 014h]
lea edx, [edx + edi*4]
mov esi, dword ptr [edx]
mov esi, dword ptr [ebx + esi*4]
mov esi, dword ptr [esi + 01Ch]
inc edi
mov dword ptr [edx], esi
cmp edi, dword ptr [eax + 4]
jb short loc_78994e
loc_789967:
xor esi, esi
cmp dword ptr [eax + 0Ch], esi
jbe short loc_789987
loc_78996e:
mov edx, dword ptr [eax + 010h]
mov ebx, dword ptr [ecx + 014h]
lea edx, [edx + esi*4]
mov edi, dword ptr [edx]
mov edi, dword ptr [ebx + edi*4]
mov edi, dword ptr [edi + 01Ch]
inc esi
mov dword ptr [edx], edi
cmp esi, dword ptr [eax + 0Ch]
jb short loc_78996e
loc_789987:
inc dword ptr [ebp - 4]
mov eax, dword ptr [ebp - 4]
cmp eax, dword ptr [ecx + 0Ch]
jb short loc_789938
loc_789992:
pop edi
pop esi
xor eax, eax
pop ebx
leave
ret
.text ends
end
