.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN4CPad12SniperZoomInEv
public loc_540b4d
public loc_540b5e
public loc_540b64
public loc_540b6d
public loc_540b70
.text segment byte public use32 'CODE'
_ZN4CPad12SniperZoomInEv:
cmp word ptr [ecx + 010Eh], 0
db 075h,033h ; jne 0x540b6d
movzx eax, word ptr [ecx + 010Ah]
cmp eax, 3
db 077h,027h ; ja 0x540b6d
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x540b70]
dd offset loc_540b70
loc_540b4d:
cmp word ptr [ecx + 0Ah], 0
jne short loc_540b5e
cmp word ptr [ecx + 01Ch], 0
jne short loc_540b5e
xor eax, eax
ret
loc_540b5e:
mov eax, 1
ret
loc_540b64:
cmp word ptr [ecx + 01Eh], 0
setne al
ret
loc_540b6d:
xor al, al
ret
loc_540b70:
dd offset loc_540b4d
dd offset loc_540b4d
dd offset loc_540b64
dd offset loc_540b4d
.text ends
end
