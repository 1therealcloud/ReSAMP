.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_5B34C0
.text segment byte public use32 'CODE'
_sub_5B34C0:
mov ax, word ptr [esp + 4]
mov edx, dword ptr [esp + 8]
mov word ptr [ecx + 048h], ax
mov eax, dword ptr [esp + 0Ch]
mov dword ptr [ecx + 040h], edx
mov dword ptr [ecx + 044h], eax
ret 0Ch
db 090h,090h,090h,090h,090h,090h
.text ends
end
