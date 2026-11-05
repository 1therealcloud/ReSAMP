.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN7CObject12CanBeDeletedEv
public loc_59f134
public loc_59f137
public loc_59f13c
.text segment byte public use32 'CODE'
_ZN7CObject12CanBeDeletedEv:
movzx eax, byte ptr [ecx + 013Ch]
dec eax
cmp eax, 5
db 077h,0Ah ; ja 0x59f137
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x59f13c]
dd offset loc_59f13c
loc_59f134:
xor al, al
ret
loc_59f137:
mov al, 1
ret
mov edi, edi
loc_59f13c:
dd offset loc_59f137
dd offset loc_59f134
dd offset loc_59f137
dd offset loc_59f134
dd offset loc_59f134
dd offset loc_59f134
nop
nop
nop
nop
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
