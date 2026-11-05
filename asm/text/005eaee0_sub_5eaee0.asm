.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_5eaee0
public loc_5eaef1
public loc_5eaef9
public loc_5eaf04
.text segment byte public use32 'CODE'
sub_5eaee0:
mov ecx, dword ptr [esp + 4]
mov edx, dword ptr [esp + 8]
cmp ecx, edx
mov eax, dword ptr [esp + 0Ch]
je short loc_5eaf04
push esi
loc_5eaef1:
test eax, eax
je short loc_5eaef9
mov esi, dword ptr [ecx]
mov dword ptr [eax], esi
loc_5eaef9:
add ecx, 4
add eax, 4
cmp ecx, edx
jne short loc_5eaef1
pop esi
loc_5eaf04:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
