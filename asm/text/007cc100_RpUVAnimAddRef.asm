.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _RpUVAnimAddRef
.text segment byte public use32 'CODE'
_RpUVAnimAddRef:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [eax + 014h]
inc dword ptr [ecx + 040h]
ret
db 090h,090h,090h,090h,090h
.text ends
end
