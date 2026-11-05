.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_5DACA0
public loc_5dacae
.text segment byte public use32 'CODE'
_sub_5DACA0:
mov eax, dword ptr [esp + 4]
cmp eax, 4
jb short loc_5dacae
xor eax, eax
ret 4
loc_5dacae:
mov eax, dword ptr [ecx + eax*4 + 0B88h]
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
