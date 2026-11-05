.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_532970
public loc_532980
public loc_53298e
.text segment byte public use32 'CODE'
_sub_532970:
mov eax, dword ptr [esp + 4]
cmp dword ptr [eax], ecx
jne short loc_532980
mov ecx, dword ptr [ecx + 4]
mov dword ptr [eax], ecx
ret 8
loc_532980:
mov eax, dword ptr [esp + 8]
test eax, eax
je short loc_53298e
mov edx, dword ptr [ecx + 4]
mov dword ptr [eax + 4], edx
loc_53298e:
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
