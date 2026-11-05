.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CCamera_obj2__constructor
.text segment byte public use32 'CODE'
CCamera_obj2__constructor:
mov eax, ecx
mov ecx, 03F800000h
mov dword ptr [eax], 0FFFFFFFFh
mov dword ptr [eax + 4], ecx
mov dword ptr [eax + 8], ecx
mov dword ptr [eax + 0Ch], 0
ret
db 090h,090h,090h,090h,090h
.text ends
end
