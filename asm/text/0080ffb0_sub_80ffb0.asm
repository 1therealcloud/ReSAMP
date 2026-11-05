.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _StalacMiteAlloc:near
public sub_80ffb0
public loc_80ffc5
.text segment byte public use32 'CODE'
sub_80ffb0:
push 8
call near ptr _StalacMiteAlloc
mov ecx, dword ptr [esp + 010h]
add esp, 4
cmp dword ptr [ecx], 0
jne short loc_80ffc5
mov dword ptr [ecx], eax
loc_80ffc5:
mov ecx, dword ptr [esp + 4]
mov dword ptr [eax], ecx
mov ecx, dword ptr [ecx + 8]
mov dword ptr [eax + 4], ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
