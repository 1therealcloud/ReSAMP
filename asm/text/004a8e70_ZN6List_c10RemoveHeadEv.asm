.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN6List_c10RemoveHeadEv
public loc_4a8e90
public loc_4a8e9f
public loc_4a8ea3
.text segment byte public use32 'CODE'
_ZN6List_c10RemoveHeadEv:
mov eax, dword ptr [ecx]
test eax, eax
je short loc_4a8ea3
cmp eax, dword ptr [ecx + 4]
jne short loc_4a8e90
mov edx, dword ptr [ecx + 8]
dec edx
mov dword ptr [ecx + 4], 0
mov dword ptr [ecx], 0
mov dword ptr [ecx + 8], edx
ret
loc_4a8e90:
mov edx, dword ptr [eax + 4]
test edx, edx
mov dword ptr [ecx], edx
je short loc_4a8e9f
mov dword ptr [edx], 0
loc_4a8e9f:
dec dword ptr [ecx + 8]
ret
loc_4a8ea3:
xor eax, eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
