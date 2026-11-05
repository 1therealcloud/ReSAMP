.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_404800
public loc_404812
.text segment byte public use32 'CODE'
_sub_404800:
mov edx, dword ptr [ecx + 4]
mov eax, dword ptr [esp + 4]
cmp byte ptr [eax + edx*1], 0
jns short loc_404812
xor eax, eax
ret 4
loc_404812:
mov edx, dword ptr [ecx]
imul eax, eax, 034h
add eax, edx
ret 4
db 090h,090h,090h,090h
.text ends
end
