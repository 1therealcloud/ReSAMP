.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_70fa70
public loc_70fa81
public loc_70fa91
public loc_70fa9d
public loc_70faa5
public loc_70fab8
public loc_70fad4
.text segment byte public use32 'CODE'
sub_70fa70:
push ebx
movzx ebx, word ptr [edx]
push ebp
mov bp, word ptr [esp + 0Ch]
xor eax, eax
test ebx, ebx
push esi
jle short loc_70faa5
loc_70fa81:
mov si, word ptr [ecx + eax*4]
cmp si, di
jne short loc_70fa91
cmp word ptr [ecx + eax*4 + 2], bp
je short loc_70fab8
loc_70fa91:
cmp si, bp
jne short loc_70fa9d
cmp word ptr [ecx + eax*4 + 2], di
je short loc_70fab8
loc_70fa9d:
movzx esi, word ptr [edx]
inc eax
cmp eax, esi
jl short loc_70fa81
loc_70faa5:
mov word ptr [ecx + ebx*4], di
movzx eax, word ptr [edx]
pop esi
mov word ptr [ecx + eax*4 + 2], bp
inc word ptr [edx]
pop ebp
pop ebx
ret
loc_70fab8:
cmp word ptr [edx], 1
jbe short loc_70fad4
mov si, word ptr [ecx + ebx*4 - 4]
mov word ptr [ecx + eax*4], si
movzx esi, word ptr [edx]
mov si, word ptr [ecx + esi*4 - 2]
mov word ptr [ecx + eax*4 + 2], si
loc_70fad4:
dec word ptr [edx]
pop esi
pop ebp
pop ebx
ret
db 090h,090h,090h,090h,090h
.text ends
end
