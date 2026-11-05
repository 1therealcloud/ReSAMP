.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_72FF40
public loc_72ff59
.text segment byte public use32 'CODE'
_sub_72FF40:
mov eax, dword ptr [ecx + 014h]
test eax, eax
je short loc_72ff59
mov edx, dword ptr [ecx + 010h]
dec edx
dec eax
mov dword ptr [ecx + 010h], edx
mov dword ptr [ecx + 014h], eax
mov ecx, dword ptr [ecx + 018h]
mov eax, dword ptr [ecx + eax*4]
ret
loc_72ff59:
xor eax, eax
ret
db 090h,090h,090h,090h
.text ends
end
