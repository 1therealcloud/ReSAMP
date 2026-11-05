.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_536C50
public loc_536c5d
public loc_536c6a
public loc_536c77
.text segment byte public use32 'CODE'
_sub_536C50:
mov eax, dword ptr [esp + 4]
cmp dword ptr [eax], ecx
jne short loc_536c5d
mov edx, dword ptr [ecx + 010h]
mov dword ptr [eax], edx
loc_536c5d:
mov eax, dword ptr [ecx + 0Ch]
test eax, eax
je short loc_536c6a
mov edx, dword ptr [ecx + 010h]
mov dword ptr [eax + 010h], edx
loc_536c6a:
mov eax, dword ptr [ecx + 010h]
test eax, eax
je short loc_536c77
mov ecx, dword ptr [ecx + 0Ch]
mov dword ptr [eax + 0Ch], ecx
loc_536c77:
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
