.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_479CD0
.text segment byte public use32 'CODE'
_sub_479CD0:
mov eax, 03F800000h
mov dword ptr [ecx], 0FFFFFFFFh
mov dword ptr [ecx + 4], eax
mov dword ptr [ecx + 8], eax
mov dword ptr [ecx + 0Ch], 0
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
