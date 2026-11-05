.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN6List_c7AddItemEP10ListItem_c
public loc_4a8e13
.text segment byte public use32 'CODE'
_ZN6List_c7AddItemEP10ListItem_c:
mov edx, dword ptr [ecx]
test edx, edx
mov eax, dword ptr [esp + 4]
mov dword ptr [ecx], eax
mov dword ptr [eax], 0
mov dword ptr [eax + 4], edx
je short loc_4a8e13
mov dword ptr [edx], eax
mov eax, dword ptr [ecx + 8]
lea edx, [eax + 1]
mov dword ptr [ecx + 8], edx
ret 4
loc_4a8e13:
mov dword ptr [ecx + 4], eax
mov eax, dword ptr [ecx + 8]
lea edx, [eax + 1]
mov dword ptr [ecx + 8], edx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
