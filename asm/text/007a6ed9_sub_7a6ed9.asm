.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7a6ed9
public loc_7a6ee6
public loc_7a6ef2
public loc_7a6efe
public loc_7a6f02
.text segment byte public use32 'CODE'
sub_7a6ed9:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [esp + 8]
push esi
xor esi, esi
sub ecx, eax
loc_7a6ee6:
mov edx, dword ptr [eax]
cmp edx, -1
je short loc_7a6ef2
cmp edx, dword ptr [ecx + eax*1]
jne short loc_7a6f02
loc_7a6ef2:
inc esi
add eax, 4
cmp esi, 4
jb short loc_7a6ee6
xor eax, eax
inc eax
loc_7a6efe:
pop esi
ret 8
loc_7a6f02:
xor eax, eax
jmp short loc_7a6efe
.text ends
end
