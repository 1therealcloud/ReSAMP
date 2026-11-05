.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_4B7EA0
.text segment byte public use32 'CODE'
_sub_4B7EA0:
xor eax, eax
mov dword ptr [ecx + 020h], eax
mov dword ptr [ecx + 024h], eax
mov dword ptr [ecx + 028h], eax
mov dword ptr [ecx + 02Ch], eax
mov dword ptr [ecx + 030h], eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
