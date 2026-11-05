.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_4f3ae0
public loc_4f3af1
public loc_4f3afd
.text segment byte public use32 'CODE'
sub_4f3ae0:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [esp + 8]
cmp eax, ecx
je short loc_4f3afd
mov edx, dword ptr [esp + 0Ch]
push esi
loc_4f3af1:
mov esi, dword ptr [edx]
mov dword ptr [eax], esi
add eax, 4
cmp eax, ecx
jne short loc_4f3af1
pop esi
loc_4f3afd:
ret
db 090h,090h
.text ends
end
