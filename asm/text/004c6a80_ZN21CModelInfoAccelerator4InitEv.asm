.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN21CModelInfoAccelerator4InitEv
.text segment byte public use32 'CODE'
_ZN21CModelInfoAccelerator4InitEv:
xor eax, eax
mov word ptr [ecx + 4], ax
mov byte ptr [ecx + 01Bh], al
mov dword ptr [ecx], eax
mov byte ptr [ecx + 01Ah], al
mov byte ptr [ecx + 6], al
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
