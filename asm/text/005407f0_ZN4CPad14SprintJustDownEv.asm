.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN4CPad14SprintJustDownEv
public loc_54080d
public loc_54081b
public loc_540827
public loc_54082f
public loc_540832
public loc_540838
.text segment byte public use32 'CODE'
_ZN4CPad14SprintJustDownEv:
cmp word ptr [ecx + 010Eh], 0
db 075h,038h ; jne 0x540832
movzx eax, word ptr [ecx + 010Ah]
cmp eax, 3
db 077h,02Ch ; ja 0x540832
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x540838]
dd offset loc_540838
loc_54080d:
cmp word ptr [ecx + 020h], 0
je short loc_54082f
cmp word ptr [ecx + 050h], 0
jmp short loc_540827
loc_54081b:
cmp word ptr [ecx + 022h], 0
je short loc_54082f
cmp word ptr [ecx + 052h], 0
loc_540827:
jne short loc_54082f
mov eax, 1
ret
loc_54082f:
xor eax, eax
ret
loc_540832:
xor al, al
ret
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_540838:
dd offset loc_54080d
dd offset loc_54080d
dd offset loc_54081b
dd offset loc_54080d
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
