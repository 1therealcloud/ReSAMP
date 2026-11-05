.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN4CPad17GetSteeringUpDownEv
public loc_53fbed
public loc_53fbf2
public loc_53fbf8
.text segment byte public use32 'CODE'
_ZN4CPad17GetSteeringUpDownEv:
cmp word ptr [ecx + 010Eh], 0
db 075h,018h ; jne 0x53fbf2
movzx eax, word ptr [ecx + 010Ah]
cmp eax, 3
db 077h,0Ch ; ja 0x53fbf2
db 0FFh,024h,085h,0F8h,0FBh,053h,00h ; jmp dword ptr [eax*4 + 0x53fbf8]
loc_53fbed:
mov ax, word ptr [ecx + 2]
ret
loc_53fbf2:
xor ax, ax
ret
db 08Bh,0FFh
loc_53fbf8:
dd offset loc_53fbed
db 0EDh,0FBh,053h,00h,0EDh,0FBh,053h,00h,0EDh,0FBh,053h,00h,090h,090h,090h,090h
db 090h,090h,090h,090h
.text ends
end
