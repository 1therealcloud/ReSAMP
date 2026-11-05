.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN4CPad19GetPedWalkLeftRightEv
public loc_53fcad
public loc_53fcb1
public loc_53fcb8
.text segment byte public use32 'CODE'
_ZN4CPad19GetPedWalkLeftRightEv:
cmp word ptr [ecx + 010Eh], 0
db 075h,017h ; jne 0x53fcb1
movzx eax, word ptr [ecx + 010Ah]
cmp eax, 3
db 077h,0Bh ; ja 0x53fcb1
db 0FFh,024h,085h,0B8h,0FCh,053h,00h ; jmp dword ptr [eax*4 + 0x53fcb8]
loc_53fcad:
mov ax, word ptr [ecx]
ret
loc_53fcb1:
xor ax, ax
ret
db 08Dh,049h,00h
loc_53fcb8:
dd offset loc_53fcad
db 0ADh,0FCh,053h,00h,0ADh,0FCh,053h,00h,0ADh,0FCh,053h,00h,090h,090h,090h,090h
db 090h,090h,090h,090h
.text ends
end
