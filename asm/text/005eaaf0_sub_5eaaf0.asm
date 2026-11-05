.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_5eaaf0
public loc_5eab01
public loc_5eab0d
.text segment byte public use32 'CODE'
sub_5eaaf0:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [esp + 8]
cmp eax, ecx
je short loc_5eab0d
mov edx, dword ptr [esp + 0Ch]
push esi
loc_5eab01:
mov esi, dword ptr [edx]
mov dword ptr [eax], esi
add eax, 4
cmp eax, ecx
jne short loc_5eab01
pop esi
loc_5eab0d:
ret
db 090h,090h
.text ends
end
