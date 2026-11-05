.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_4D83B0
public loc_4d83c4
.text segment byte public use32 'CODE'
_sub_4D83B0:
mov eax, dword ptr [ecx + 018h]
cmp eax, 2
jl short loc_4d83c4
cmp eax, 3
jg short loc_4d83c4
mov dword ptr [ecx + 018h], 0
loc_4d83c4:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
