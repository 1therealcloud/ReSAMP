.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_598360
public loc_598377
public loc_598383
public loc_598386
.text segment byte public use32 'CODE'
sub_598360:
mov edx, dword ptr [ecx + 043A8h]
push esi
xor eax, eax
test edx, edx
jle short loc_598383
mov esi, dword ptr [esp + 8]
add ecx, 043ACh
loc_598377:
cmp dword ptr [ecx], esi
je short loc_598386
inc eax
add ecx, 01Ch
cmp eax, edx
jl short loc_598377
loc_598383:
or eax, 0FFFFFFFFh
loc_598386:
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
