.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN4CPad13GetAccelerateEv
public loc_54040d
public loc_540412
public loc_540425
public loc_54042c
.text segment byte public use32 'CODE'
_ZN4CPad13GetAccelerateEv:
cmp word ptr [ecx + 010Eh], 0
db 075h,02Bh ; jne 0x540425
movzx eax, word ptr [ecx + 010Ah]
cmp eax, 3
db 077h,01Fh ; ja 0x540425
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x54042c]
dd offset loc_54042c
loc_54040d:
mov ax, word ptr [ecx + 020h]
ret
loc_540412:
movsx eax, word ptr [ecx + 6]
neg eax
shl eax, 1
xor ecx, ecx
test eax, eax
setl cl
dec ecx
and eax, ecx
ret
loc_540425:
xor ax, ax
ret
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_54042c:
dd offset loc_54040d
dd offset loc_54040d
dd offset loc_54040d
dd offset loc_540412
nop
nop
nop
nop
.text ends
end
