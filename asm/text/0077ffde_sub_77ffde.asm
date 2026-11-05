.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_77ffde
public loc_77ffee
public loc_780007
public loc_78000e
public loc_780024
public loc_780026
public loc_780037
.text segment byte public use32 'CODE'
sub_77ffde:
push esi
mov esi, dword ptr [esp + 0Ch]
test esi, esi
jne short loc_77ffee
mov eax, 08876086Ch
jmp short loc_780037
loc_77ffee:
mov edx, dword ptr [esp + 8]
mov eax, dword ptr [edx + 8]
cmp eax, 014h
jb short loc_780007
mov ecx, dword ptr [edx + 0Ch]
cmp dword ptr [ecx], 014h
jb short loc_780007
cmp dword ptr [ecx + 4], eax
jb short loc_78000e
loc_780007:
mov eax, 088760B59h
jmp short loc_780037
loc_78000e:
push edi
xor eax, eax
mov edi, esi
stosd
stosd
stosd
mov edi, dword ptr [ecx + 4]
test edi, edi
je short loc_780024
mov eax, dword ptr [edx + 0Ch]
add eax, edi
jmp short loc_780026
loc_780024:
xor eax, eax
loc_780026:
mov dword ptr [esi], eax
mov eax, dword ptr [ecx + 8]
mov dword ptr [esi + 4], eax
mov eax, dword ptr [ecx + 0Ch]
mov dword ptr [esi + 8], eax
xor eax, eax
pop edi
loc_780037:
pop esi
ret 8
.text ends
end
