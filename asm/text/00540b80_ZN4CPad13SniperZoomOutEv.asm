.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN4CPad13SniperZoomOutEv
public loc_540b9d
public loc_540bae
public loc_540bb4
public loc_540bbd
public loc_540bc0
.text segment byte public use32 'CODE'
_ZN4CPad13SniperZoomOutEv:
cmp word ptr [ecx + 010Eh], 0
db 075h,033h ; jne 0x540bbd
movzx eax, word ptr [ecx + 010Ah]
cmp eax, 3
db 077h,027h ; ja 0x540bbd
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x540bc0]
dd offset loc_540bc0
loc_540b9d:
cmp word ptr [ecx + 0Eh], 0
jne short loc_540bae
cmp word ptr [ecx + 020h], 0
jne short loc_540bae
xor eax, eax
ret
loc_540bae:
mov eax, 1
ret
loc_540bb4:
cmp word ptr [ecx + 01Ch], 0
setne al
ret
loc_540bbd:
xor al, al
ret
loc_540bc0:
dd offset loc_540b9d
dd offset loc_540b9d
dd offset loc_540bb4
dd offset loc_540b9d
.text ends
end
