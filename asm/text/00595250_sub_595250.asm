.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_595250
public loc_595260
public loc_595270
public loc_59527f
.text segment byte public use32 'CODE'
sub_595250:
push esi
mov esi, dword ptr [esp + 8]
xor edx, edx
add ecx, 010h
nop
nop
nop
nop
nop
nop
loc_595260:
mov eax, dword ptr [ecx]
test eax, eax
je short loc_595270
mov eax, dword ptr [eax + 014h]
movzx eax, byte ptr [eax]
cmp eax, esi
je short loc_59527f
loc_595270:
inc edx
add ecx, 4
cmp edx, 8
jl short loc_595260
xor al, al
pop esi
ret 4
loc_59527f:
mov al, 1
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
