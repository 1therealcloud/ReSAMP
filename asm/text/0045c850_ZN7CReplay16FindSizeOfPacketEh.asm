.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN7CReplay16FindSizeOfPacketEh
public loc_45c861
public loc_45c867
public loc_45c86d
public loc_45c873
public loc_45c879
public loc_45c87f
public loc_45c885
public loc_45c88b
public loc_45c891
public loc_45c897
public loc_45c89d
public loc_45c8a3
public loc_45c8a8
.text segment byte public use32 'CODE'
_ZN7CReplay16FindSizeOfPacketEh:
movzx eax, byte ptr [esp + 4]
cmp eax, 013h
db 077h,049h ; ja 0x45c8a3
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x45c8a8]
dd offset loc_45c8a8
loc_45c861:
mov eax, 4
ret
loc_45c867:
mov eax, 038h
ret
loc_45c86d:
mov eax, 03Ch
ret
loc_45c873:
mov eax, 04Ch
ret
loc_45c879:
mov eax, 034h
ret
loc_45c87f:
mov eax, 058h
ret
loc_45c885:
mov eax, 8
ret
loc_45c88b:
mov eax, 01Ch
ret
loc_45c891:
mov eax, 010h
ret
loc_45c897:
mov eax, 014h
ret
loc_45c89d:
mov eax, 078h
ret
loc_45c8a3:
xor eax, eax
ret
mov edi, edi
loc_45c8a8:
dd offset loc_45c861
dd offset loc_45c879
dd offset loc_45c867
dd offset loc_45c885
dd offset loc_45c879
dd offset loc_45c87f
dd offset loc_45c861
dd offset loc_45c885
dd offset loc_45c861
dd offset loc_45c885
dd offset loc_45c88b
dd offset loc_45c897
dd offset loc_45c891
dd offset loc_45c861
dd offset loc_45c861
dd offset loc_45c867
dd offset loc_45c867
dd offset loc_45c86d
dd offset loc_45c873
dd offset loc_45c89d
nop
nop
nop
nop
nop
nop
nop
nop
.text ends
end
