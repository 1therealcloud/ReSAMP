.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _CPool_CVehicle__atIndex
public loc_41cc22
.text segment byte public use32 'CODE'
_CPool_CVehicle__atIndex:
mov edx, dword ptr [ecx + 4]
mov eax, dword ptr [esp + 4]
cmp byte ptr [edx + eax*1], 0
jns short loc_41cc22
xor eax, eax
ret 4
loc_41cc22:
mov edx, dword ptr [ecx]
imul eax, eax, 0A18h
add eax, edx
ret 4
db 090h
.text ends
end
