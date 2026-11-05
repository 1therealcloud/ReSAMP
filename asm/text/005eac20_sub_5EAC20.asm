.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_5EAC20
public loc_5eac31
public loc_5eac41
.text segment byte public use32 'CODE'
_sub_5EAC20:
mov edx, dword ptr [esp + 8]
mov eax, dword ptr [esp + 0Ch]
cmp edx, eax
mov ecx, dword ptr [esp + 010h]
je short loc_5eac41
push esi
loc_5eac31:
mov esi, dword ptr [eax - 4]
sub eax, 4
sub ecx, 4
cmp eax, edx
mov dword ptr [ecx], esi
jne short loc_5eac31
pop esi
loc_5eac41:
mov eax, dword ptr [esp + 4]
mov dword ptr [eax], ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
