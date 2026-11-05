.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_69c3c0
public loc_69c3d0
public loc_69c3e3
.text segment byte public use32 'CODE'
sub_69c3c0:
mov ecx, dword ptr [esp + 4]
xor eax, eax
add ecx, 010h
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_69c3d0:
cmp dword ptr [ecx], 0
jne short loc_69c3e3
inc eax
add ecx, 014h
cmp eax, 8
jl short loc_69c3d0
mov al, 1
ret 4
loc_69c3e3:
xor al, al
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
