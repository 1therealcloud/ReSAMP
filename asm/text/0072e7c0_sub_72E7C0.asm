.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_72E7C0
public loc_72e7d0
public loc_72e7d7
.text segment byte public use32 'CODE'
_sub_72E7C0:
mov eax, dword ptr [ecx + 010h]
mov ecx, dword ptr [esp + 4]
cmp dword ptr [eax], ecx
jae short loc_72e7d7
jmp short loc_72e7d0
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_72e7d0:
mov eax, dword ptr [eax + 010h]
cmp dword ptr [eax], ecx
jb short loc_72e7d0
loc_72e7d7:
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
