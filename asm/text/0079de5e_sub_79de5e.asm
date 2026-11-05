.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_79de5e
public loc_79de6b
public loc_79de77
public loc_79de83
public loc_79de87
.text segment byte public use32 'CODE'
sub_79de5e:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [esp + 8]
push esi
xor esi, esi
sub ecx, eax
loc_79de6b:
mov edx, dword ptr [eax]
cmp edx, -1
je short loc_79de77
cmp edx, dword ptr [ecx + eax*1]
jne short loc_79de87
loc_79de77:
inc esi
add eax, 4
cmp esi, 4
jb short loc_79de6b
xor eax, eax
inc eax
loc_79de83:
pop esi
ret 8
loc_79de87:
xor eax, eax
jmp short loc_79de83
.text ends
end
