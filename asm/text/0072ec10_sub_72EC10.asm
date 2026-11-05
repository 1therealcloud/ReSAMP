.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_72EC10
public loc_72ec30
.text segment byte public use32 'CODE'
_sub_72EC10:
mov eax, dword ptr [ecx + 010h]
lea edx, [ecx + 018h]
cmp eax, edx
je short loc_72ec30
dec dword ptr [ecx + 038h]
mov ecx, dword ptr [eax + 010h]
mov edx, dword ptr [eax + 014h]
mov dword ptr [ecx + 014h], edx
mov ecx, dword ptr [eax + 014h]
mov edx, dword ptr [eax + 010h]
mov dword ptr [ecx + 010h], edx
ret
loc_72ec30:
inc dword ptr [ecx + 034h]
xor eax, eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
