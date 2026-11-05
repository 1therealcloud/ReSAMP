.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fZero:byte
extern unk_871e00:byte
extern unk_871e04:byte
extern unk_871e08:byte
extern unk_871e0c:byte
extern unk_871e10:byte
extern unk_871e14:byte
extern unk_871e18:byte
extern unk_871e1c:byte
extern unk_871e20:byte
extern unk_871e24:byte
public sub_6d3e00
public loc_6d3e1e
public loc_6d3e25
public loc_6d3e2c
public loc_6d3e33
public loc_6d3e3a
public loc_6d3e41
public loc_6d3e48
public loc_6d3e4f
public loc_6d3e56
public loc_6d3e5d
public loc_6d3e64
public loc_6d3e6c
public loc_6d3e98
.text segment byte public use32 'CODE'
sub_6d3e00:
movsx eax, word ptr [ecx + 022h]
add eax, 0FFFFFE57h
cmp eax, 097h
db 077h,054h ; ja 0x6d3e64
db 0Fh,0B6h,080h ; movzx eax, byte ptr [eax + 0x6d3e98]
dd offset loc_6d3e98
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x6d3e6c]
dd offset loc_6d3e6c
loc_6d3e1e:
fld dword ptr ds:[unk_871e00]
ret
loc_6d3e25:
fld dword ptr ds:[unk_871e04]
ret
loc_6d3e2c:
fld dword ptr ds:[unk_871e08]
ret
loc_6d3e33:
fld dword ptr ds:[unk_871e0c]
ret
loc_6d3e3a:
fld dword ptr ds:[unk_871e10]
ret
loc_6d3e41:
fld dword ptr ds:[unk_871e14]
ret
loc_6d3e48:
fld dword ptr ds:[unk_871e18]
ret
loc_6d3e4f:
fld dword ptr ds:[unk_871e1c]
ret
loc_6d3e56:
fld dword ptr ds:[unk_871e20]
ret
loc_6d3e5d:
fld dword ptr ds:[unk_871e24]
ret
loc_6d3e64:
fld dword ptr ds:[fZero]
ret
nop
loc_6d3e6c:
dd offset loc_6d3e1e
dd offset loc_6d3e25
dd offset loc_6d3e5d
dd offset loc_6d3e2c
dd offset loc_6d3e41
dd offset loc_6d3e48
dd offset loc_6d3e33
dd offset loc_6d3e4f
dd offset loc_6d3e56
dd offset loc_6d3e3a
dd offset loc_6d3e64
loc_6d3e98:
db 00h,0Ah,0Ah,0Ah,0Ah,0Ah,0Ah,0Ah,0Ah,0Ah,0Ah,0Ah,0Ah,0Ah,0Ah,0Ah
db 0Ah,0Ah,0Ah,0Ah,0Ah,0Ah,01h,0Ah,0Ah,0Ah,0Ah,0Ah,0Ah,0Ah,0Ah,0Ah
db 0Ah,0Ah,0Ah,0Ah,0Ah,0Ah,0Ah,02h,0Ah,0Ah,0Ah,0Ah,0Ah,0Ah,0Ah,0Ah
db 0Ah,0Ah,0Ah,03h,0Ah,0Ah,0Ah,0Ah,0Ah,0Ah,0Ah,0Ah,0Ah,0Ah,04h,0Ah
db 0Ah,0Ah,0Ah,0Ah,0Ah,0Ah,0Ah,0Ah,05h,0Ah,0Ah,0Ah,0Ah,0Ah,0Ah,0Ah
db 0Ah,0Ah,0Ah,0Ah,0Ah,0Ah,0Ah,0Ah,0Ah,0Ah,0Ah,0Ah,0Ah,0Ah,0Ah,06h
db 0Ah,0Ah,0Ah,0Ah,0Ah,0Ah,0Ah,0Ah,0Ah,0Ah,0Ah,0Ah,0Ah,0Ah,0Ah,0Ah
db 0Ah,0Ah,0Ah,0Ah,0Ah,0Ah,0Ah,0Ah,0Ah,0Ah,0Ah,07h,0Ah,0Ah,0Ah,0Ah
db 0Ah,0Ah,0Ah,0Ah,0Ah,0Ah,0Ah,0Ah,0Ah,0Ah,0Ah,08h,0Ah,0Ah,0Ah,0Ah
db 0Ah,0Ah,0Ah,0Ah,0Ah,0Ah,0Ah,09h
.text ends
end
