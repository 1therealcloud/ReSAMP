.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_5E9FE0
public loc_5e9ff0
.text segment byte public use32 'CODE'
_sub_5E9FE0:
mov eax, dword ptr [esp + 4]
test eax, eax
je short loc_5e9ff0
mov ecx, dword ptr [esp + 8]
mov edx, dword ptr [ecx]
mov dword ptr [eax], edx
loc_5e9ff0:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
