.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_602080
public loc_602088
public loc_602099
.text segment byte public use32 'CODE'
_sub_602080:
xor eax, eax
add ecx, 0288h
loc_602088:
cmp dword ptr [ecx], 0
jne short loc_602099
inc eax
add ecx, 4
cmp eax, 3
jl short loc_602088
xor al, al
ret
loc_602099:
mov al, 1
ret
db 090h,090h,090h,090h
.text ends
end
