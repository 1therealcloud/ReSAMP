.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_4f3940
public loc_4f3951
public loc_4f3959
public loc_4f3964
.text segment byte public use32 'CODE'
sub_4f3940:
mov ecx, dword ptr [esp + 4]
mov edx, dword ptr [esp + 8]
cmp ecx, edx
mov eax, dword ptr [esp + 0Ch]
je short loc_4f3964
push esi
loc_4f3951:
test eax, eax
je short loc_4f3959
mov esi, dword ptr [ecx]
mov dword ptr [eax], esi
loc_4f3959:
add ecx, 4
add eax, 4
cmp ecx, edx
jne short loc_4f3951
pop esi
loc_4f3964:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
