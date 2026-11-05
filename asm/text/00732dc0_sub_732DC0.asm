.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_732DC0
.text segment byte public use32 'CODE'
_sub_732DC0:
mov eax, dword ptr [ecx + 010h]
mov edx, dword ptr [ecx + 0Ch]
mov dword ptr [eax + 0Ch], edx
mov eax, dword ptr [ecx + 0Ch]
mov ecx, dword ptr [ecx + 010h]
mov dword ptr [eax + 010h], ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
