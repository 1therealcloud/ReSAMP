.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public dummy_6020A0
public loc_6020b0
public loc_6020c2
.text segment byte public use32 'CODE'
dummy_6020A0:
mov edx, dword ptr [esp + 4]
xor eax, eax
add ecx, 0288h
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_6020b0:
cmp dword ptr [ecx], edx
je short loc_6020c2
inc eax
add ecx, 4
cmp eax, 3
jl short loc_6020b0
xor al, al
ret 4
loc_6020c2:
mov al, 1
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
