.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_5E9D70
public loc_5e9d82
.text segment byte public use32 'CODE'
_sub_5E9D70:
mov edx, dword ptr [ecx + 4]
mov eax, dword ptr [esp + 4]
cmp byte ptr [eax + edx*1], 0
jns short loc_5e9d82
xor eax, eax
ret 4
loc_5e9d82:
mov edx, dword ptr [ecx]
imul eax, eax, 0C4h
add eax, edx
ret 4
db 090h
.text ends
end
