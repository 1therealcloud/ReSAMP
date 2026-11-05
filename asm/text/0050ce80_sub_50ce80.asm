.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_50ce80
public loc_50ce97
public loc_50cea3
public loc_50cea9
.text segment byte public use32 'CODE'
sub_50ce80:
mov edx, dword ptr [ecx + 0C48h]
push esi
xor eax, eax
test edx, edx
jle short loc_50cea3
mov esi, dword ptr [esp + 8]
add ecx, 0C4Ch
loc_50ce97:
cmp dword ptr [ecx], esi
je short loc_50cea9
inc eax
add ecx, 4
cmp eax, edx
jl short loc_50ce97
loc_50cea3:
xor al, al
pop esi
ret 4
loc_50cea9:
mov al, 1
pop esi
ret 4
db 090h
.text ends
end
