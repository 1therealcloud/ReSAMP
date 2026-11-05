.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_72F3D0
public loc_72f3e7
.text segment byte public use32 'CODE'
_sub_72F3D0:
mov ecx, dword ptr [esp + 8]
mov eax, dword ptr [esp + 4]
cmp eax, dword ptr [ecx]
jb short loc_72f3e7
cmp eax, dword ptr [ecx + 4]
jae short loc_72f3e7
mov eax, 1
ret
loc_72f3e7:
xor eax, eax
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
