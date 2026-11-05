.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _RwFrameDirty
.text segment byte public use32 'CODE'
_RwFrameDirty:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [eax + 0A0h]
mov al, byte ptr [ecx + 3]
and eax, 3
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
