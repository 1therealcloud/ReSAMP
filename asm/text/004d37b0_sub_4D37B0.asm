.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_4D37B0
public loc_4d37c1
.text segment byte public use32 'CODE'
_sub_4D37B0:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [eax]
test ecx, ecx
mov edx, dword ptr [esp + 8]
je short loc_4d37c1
mov dword ptr [ecx + 4], edx
loc_4d37c1:
mov ecx, dword ptr [eax]
mov dword ptr [edx], ecx
mov dword ptr [edx + 4], eax
mov dword ptr [eax], edx
ret
db 090h,090h,090h,090h,090h
.text ends
end
