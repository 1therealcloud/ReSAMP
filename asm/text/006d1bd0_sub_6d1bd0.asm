.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_6d1bd0
public loc_6d1bdd
public loc_6d1be5
public loc_6d1bf7
.text segment byte public use32 'CODE'
sub_6d1bd0:
mov edx, dword ptr [esp + 4]
test edx, edx
jne short loc_6d1bdd
xor al, al
ret 4
loc_6d1bdd:
xor eax, eax
add ecx, 0464h
loc_6d1be5:
cmp dword ptr [ecx], edx
je short loc_6d1bf7
inc eax
add ecx, 4
cmp eax, 8
jl short loc_6d1be5
xor al, al
ret 4
loc_6d1bf7:
mov al, 1
ret 4
db 090h,090h,090h,090h
.text ends
end
