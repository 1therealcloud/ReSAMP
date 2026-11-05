.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_5329C0
public loc_5329cd
public loc_5329da
public loc_5329e7
.text segment byte public use32 'CODE'
_sub_5329C0:
mov eax, dword ptr [esp + 4]
cmp dword ptr [eax], ecx
jne short loc_5329cd
mov edx, dword ptr [ecx + 4]
mov dword ptr [eax], edx
loc_5329cd:
mov eax, dword ptr [ecx + 8]
test eax, eax
je short loc_5329da
mov edx, dword ptr [ecx + 4]
mov dword ptr [eax + 4], edx
loc_5329da:
mov eax, dword ptr [ecx + 4]
test eax, eax
je short loc_5329e7
mov ecx, dword ptr [ecx + 8]
mov dword ptr [eax + 8], ecx
loc_5329e7:
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
