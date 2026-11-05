.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN4CPad20GetSteeringLeftRightEv
public loc_53fb9d
public loc_53fbad
public loc_53fbb4
.text segment byte public use32 'CODE'
_ZN4CPad20GetSteeringLeftRightEv:
cmp word ptr [ecx + 010Eh], 0
db 075h,023h ; jne 0x53fbad
movzx eax, word ptr [ecx + 010Ah]
cmp eax, 3
db 077h,017h ; ja 0x53fbad
db 0FFh,024h,085h,0B4h,0FBh,053h,00h ; jmp dword ptr [eax*4 + 0x53fbb4]
loc_53fb9d:
mov ax, word ptr [ecx]
mov edx, dword ptr [ecx + 074h]
mov word ptr [ecx + 060h], ax
mov ax, word ptr [ecx + edx*2 + 060h]
ret
loc_53fbad:
xor ax, ax
ret
db 08Dh,049h,00h
loc_53fbb4:
dd offset loc_53fb9d
db 09Dh,0FBh,053h,00h,09Dh,0FBh,053h,00h,09Dh,0FBh,053h,00h,090h,090h,090h,090h
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
