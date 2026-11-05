.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_6d1c00
public loc_6d1c10
public loc_6d1c1e
public loc_6d1c2d
.text segment byte public use32 'CODE'
sub_6d1c00:
push esi
mov esi, dword ptr [esp + 8]
xor edx, edx
add ecx, 0464h
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_6d1c10:
mov eax, dword ptr [ecx]
test eax, eax
je short loc_6d1c1e
movsx eax, word ptr [eax + 022h]
cmp eax, esi
je short loc_6d1c2d
loc_6d1c1e:
inc edx
add ecx, 4
cmp edx, 8
jl short loc_6d1c10
xor al, al
pop esi
ret 4
loc_6d1c2d:
mov al, 1
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
