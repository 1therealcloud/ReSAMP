.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_5EAB50
public loc_5eab61
public loc_5eab70
.text segment byte public use32 'CODE'
_sub_5EAB50:
mov eax, dword ptr [esp + 8]
mov edx, dword ptr [esp + 0Ch]
cmp eax, edx
mov ecx, dword ptr [esp + 010h]
je short loc_5eab70
push esi
loc_5eab61:
mov esi, dword ptr [eax]
mov dword ptr [ecx], esi
add eax, 4
add ecx, 4
cmp eax, edx
jne short loc_5eab61
pop esi
loc_5eab70:
mov eax, dword ptr [esp + 4]
mov dword ptr [eax], ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
