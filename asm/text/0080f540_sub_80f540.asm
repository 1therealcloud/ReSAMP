.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_80f540
public loc_80f554
public loc_80f560
public loc_80f563
.text segment byte public use32 'CODE'
sub_80f540:
mov ecx, dword ptr [esp + 4]
xor eax, eax
push esi
mov edx, dword ptr [ecx]
test edx, edx
jbe short loc_80f560
mov ecx, dword ptr [ecx + 4]
mov esi, dword ptr [esp + 0Ch]
loc_80f554:
cmp dword ptr [ecx], esi
je short loc_80f563
inc eax
add ecx, 0Ch
cmp eax, edx
jb short loc_80f554
loc_80f560:
or eax, 0FFFFFFFFh
loc_80f563:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
