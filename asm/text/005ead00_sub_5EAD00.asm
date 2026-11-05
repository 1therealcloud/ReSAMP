.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_5EAD00
public loc_5ead11
public loc_5ead21
.text segment byte public use32 'CODE'
_sub_5EAD00:
mov edx, dword ptr [esp + 8]
mov eax, dword ptr [esp + 0Ch]
cmp edx, eax
mov ecx, dword ptr [esp + 010h]
je short loc_5ead21
push esi
loc_5ead11:
mov esi, dword ptr [eax - 4]
sub eax, 4
sub ecx, 4
cmp eax, edx
mov dword ptr [ecx], esi
jne short loc_5ead11
pop esi
loc_5ead21:
mov eax, dword ptr [esp + 4]
mov dword ptr [eax], ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
