.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_5f69e0
public loc_5f69f0
public loc_5f6a01
public loc_5f6a03
.text segment byte public use32 'CODE'
sub_5f69e0:
push esi
mov esi, dword ptr [esp + 8]
xor al, al
test esi, esi
je short loc_5f6a03
xor edx, edx
add ecx, 4
loc_5f69f0:
cmp dword ptr [ecx], esi
je short loc_5f6a01
inc edx
add ecx, 4
cmp edx, 7
jl short loc_5f69f0
pop esi
ret 4
loc_5f6a01:
mov al, 1
loc_5f6a03:
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
