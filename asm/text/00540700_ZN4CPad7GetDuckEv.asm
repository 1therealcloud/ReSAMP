.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN4CPad7GetDuckEv
public loc_540714
public loc_540717
.text segment byte public use32 'CODE'
_ZN4CPad7GetDuckEv:
cmp word ptr [ecx + 010Eh], 0
jne short loc_540714
mov al, byte ptr [ecx + 011Ah]
test al, al
je short loc_540717
loc_540714:
xor al, al
ret
loc_540717:
cmp word ptr [ecx + 024h], 0
setne al
ret
.text ends
end
