.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN4CPad27CycleCameraModeDownJustDownEv
public loc_540503
public loc_540517
public loc_54051a
public loc_540520
.text segment byte public use32 'CODE'
_ZN4CPad27CycleCameraModeDownJustDownEv:
movzx eax, word ptr [ecx + 010Ah]
cmp eax, 3
db 077h,01Eh ; ja 0x54051a
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x540520]
dd offset loc_540520
loc_540503:
cmp word ptr [ecx + 012h], 0
je short loc_540517
cmp word ptr [ecx + 042h], 0
jne short loc_540517
mov eax, 1
ret
loc_540517:
xor eax, eax
ret
loc_54051a:
xor al, al
ret
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_540520:
dd offset loc_54051a
dd offset loc_540503
dd offset loc_54051a
dd offset loc_54051a
.text ends
end
