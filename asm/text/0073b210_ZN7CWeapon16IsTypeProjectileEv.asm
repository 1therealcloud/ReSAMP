.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN7CWeapon16IsTypeProjectileEv
public loc_73b22e
.text segment byte public use32 'CODE'
_ZN7CWeapon16IsTypeProjectileEv:
mov eax, dword ptr [ecx]
cmp eax, 010h
je short loc_73b22e
cmp eax, 027h
je short loc_73b22e
cmp eax, 011h
je short loc_73b22e
cmp eax, 012h
je short loc_73b22e
cmp eax, 015h
je short loc_73b22e
xor al, al
ret
loc_73b22e:
mov al, 1
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
