.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_5EB110
public loc_5eb121
public loc_5eb12f
.text segment byte public use32 'CODE'
_sub_5EB110:
mov eax, dword ptr [esp + 8]
mov edx, dword ptr [esp + 0Ch]
cmp eax, edx
mov ecx, dword ptr [esp + 010h]
push esi
je short loc_5eb12f
loc_5eb121:
mov esi, dword ptr [eax]
mov dword ptr [ecx], esi
add eax, 4
add ecx, 4
cmp eax, edx
jne short loc_5eb121
loc_5eb12f:
mov eax, dword ptr [esp + 8]
mov dword ptr [eax], ecx
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
