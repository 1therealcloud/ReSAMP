.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_420980
public loc_42099c
public loc_4209a2
.text segment byte public use32 'CODE'
sub_420980:
mov ax, word ptr [ecx]
push esi
mov esi, dword ptr [esp + 8]
mov dx, word ptr [esi]
cmp ax, dx
jb short loc_4209a2
jne short loc_42099c
mov ax, word ptr [ecx + 2]
cmp ax, word ptr [esi + 2]
jb short loc_4209a2
loc_42099c:
xor eax, eax
pop esi
ret 4
loc_4209a2:
mov eax, 1
pop esi
ret 4
db 090h,090h,090h,090h,090h
.text ends
end
