.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_5f7760
public loc_5f7768
public loc_5f7774
public loc_5f7788
public loc_5f7793
.text segment byte public use32 'CODE'
sub_5f7760:
xor al, al
xor edx, edx
add ecx, 010h
push esi
loc_5f7768:
mov esi, dword ptr [ecx - 4]
test esi, esi
je short loc_5f7774
cmp dword ptr [ecx], 0
jne short loc_5f7793
loc_5f7774:
mov esi, dword ptr [ecx + 09Ch]
test esi, esi
je short loc_5f7788
mov esi, dword ptr [ecx + 0A0h]
test esi, esi
jne short loc_5f7793
loc_5f7788:
inc edx
add ecx, 014h
cmp edx, 8
jl short loc_5f7768
pop esi
ret
loc_5f7793:
mov al, 1
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
