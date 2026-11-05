.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_5421B0
public loc_5421c9
.text segment byte public use32 'CODE'
_sub_5421B0:
mov eax, dword ptr [esp + 4]
mov dword ptr [ecx + 0Ch], 0
mov edx, dword ptr [eax]
mov dword ptr [ecx + 010h], edx
mov edx, dword ptr [eax]
test edx, edx
je short loc_5421c9
mov dword ptr [edx + 0Ch], ecx
loc_5421c9:
mov dword ptr [eax], ecx
ret 4
db 090h,090h
.text ends
end
