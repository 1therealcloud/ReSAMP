.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_5eb140
public loc_5eb151
public loc_5eb160
.text segment byte public use32 'CODE'
sub_5eb140:
mov edx, dword ptr [esp + 8]
mov eax, dword ptr [esp + 0Ch]
cmp edx, eax
mov ecx, dword ptr [esp + 010h]
push esi
je short loc_5eb160
loc_5eb151:
mov esi, dword ptr [eax - 4]
sub eax, 4
sub ecx, 4
cmp eax, edx
mov dword ptr [ecx], esi
jne short loc_5eb151
loc_5eb160:
mov eax, dword ptr [esp + 8]
mov dword ptr [eax], ecx
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
