.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_5EA060
public loc_5ea07c
.text segment byte public use32 'CODE'
_sub_5EA060:
mov eax, dword ptr [esp + 4]
test eax, eax
je short loc_5ea07c
mov ecx, dword ptr [esp + 8]
mov edx, dword ptr [ecx]
mov dword ptr [eax], edx
mov edx, dword ptr [ecx + 4]
mov dword ptr [eax + 4], edx
mov ecx, dword ptr [ecx + 8]
mov dword ptr [eax + 8], ecx
loc_5ea07c:
ret
db 090h,090h,090h
.text ends
end
