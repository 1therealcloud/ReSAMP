.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CPtrNodeDouble__addToList
public loc_5329b9
.text segment byte public use32 'CODE'
CPtrNodeDouble__addToList:
mov eax, dword ptr [esp + 4]
mov dword ptr [ecx + 8], 0
mov edx, dword ptr [eax]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [eax]
test edx, edx
je short loc_5329b9
mov dword ptr [edx + 8], ecx
loc_5329b9:
mov dword ptr [eax], ecx
ret 4
db 090h,090h
.text ends
end
