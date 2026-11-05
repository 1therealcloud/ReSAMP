.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_7467D0
public loc_7467e0
public loc_7467f2
.text segment byte public use32 'CODE'
_sub_7467D0:
mov ecx, dword ptr [esp + 4]
mov edx, dword ptr [esp + 8]
xor eax, eax
cmp ecx, edx
jae short loc_7467f2
push esi
nop
loc_7467e0:
mov esi, dword ptr [ecx]
and esi, 0FFFFFFh
add ecx, 4
add eax, esi
cmp ecx, edx
jb short loc_7467e0
pop esi
loc_7467f2:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
