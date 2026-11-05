.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_681820
public loc_681830
public loc_681841
.text segment byte public use32 'CODE'
sub_681820:
push esi
mov esi, dword ptr [esp + 8]
xor al, al
xor edx, edx
add ecx, 014h
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_681830:
cmp esi, dword ptr [ecx]
je short loc_681841
inc edx
add ecx, 4
cmp edx, 6
jl short loc_681830
pop esi
ret 4
loc_681841:
mov al, 1
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
