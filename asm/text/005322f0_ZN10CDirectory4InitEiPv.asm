.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN10CDirectory4InitEiPv
.text segment byte public use32 'CODE'
_ZN10CDirectory4InitEiPv:
mov edx, dword ptr [esp + 4]
xor eax, eax
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [esp + 8]
mov dword ptr [ecx + 8], eax
mov dword ptr [ecx], edx
mov byte ptr [ecx + 0Ch], al
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
