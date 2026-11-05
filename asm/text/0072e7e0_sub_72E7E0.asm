.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_72E7E0
public loc_72e7f2
public loc_72e7f9
.text segment byte public use32 'CODE'
_sub_72E7E0:
mov eax, dword ptr [ecx + 010h]
mov ecx, dword ptr [esp + 4]
mov edx, dword ptr [eax]
push esi
mov esi, dword ptr [ecx]
cmp edx, esi
jae short loc_72e7f9
mov edx, esi
loc_72e7f2:
mov eax, dword ptr [eax + 010h]
cmp dword ptr [eax], edx
jb short loc_72e7f2
loc_72e7f9:
mov eax, dword ptr [eax + 014h]
mov edx, dword ptr [eax + 010h]
mov dword ptr [ecx + 010h], edx
mov edx, dword ptr [eax + 010h]
mov dword ptr [edx + 014h], ecx
mov dword ptr [ecx + 014h], eax
mov dword ptr [eax + 010h], ecx
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
