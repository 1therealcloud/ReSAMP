.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_5eae70
public loc_5eae81
public loc_5eae89
public loc_5eae94
.text segment byte public use32 'CODE'
sub_5eae70:
mov ecx, dword ptr [esp + 4]
mov edx, dword ptr [esp + 8]
cmp ecx, edx
mov eax, dword ptr [esp + 0Ch]
je short loc_5eae94
push esi
loc_5eae81:
test eax, eax
je short loc_5eae89
mov esi, dword ptr [ecx]
mov dword ptr [eax], esi
loc_5eae89:
add ecx, 4
add eax, 4
cmp ecx, edx
jne short loc_5eae81
pop esi
loc_5eae94:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
