.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_5DB090
.text segment byte public use32 'CODE'
_sub_5DB090:
mov eax, ecx
mov dword ptr [eax], 0
mov dword ptr [eax + 0B84h], 0
xor ecx, ecx
mov dword ptr [eax + 0B88h], ecx
mov dword ptr [eax + 0B8Ch], ecx
mov dword ptr [eax + 0B90h], ecx
mov dword ptr [eax + 0B94h], ecx
ret
db 090h,090h,090h
.text ends
end
