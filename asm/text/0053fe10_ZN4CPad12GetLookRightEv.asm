.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN4CPad12GetLookRightEv
public loc_53fe2a
public loc_53fe39
public loc_53fe3c
public loc_53fe4c
.text segment byte public use32 'CODE'
_ZN4CPad12GetLookRightEv:
cmp word ptr [ecx + 010Eh], 0
jne short loc_53fe39
mov dx, word ptr [ecx + 0Eh]
test dx, dx
je short loc_53fe2a
cmp word ptr [ecx + 03Eh], 0
je short loc_53fe39
loc_53fe2a:
mov ax, word ptr [ecx + 0Ah]
test ax, ax
jne short loc_53fe3c
cmp word ptr [ecx + 03Ah], ax
je short loc_53fe3c
loc_53fe39:
xor al, al
ret
loc_53fe3c:
test dx, dx
je short loc_53fe4c
test ax, ax
jne short loc_53fe4c
mov eax, 1
ret
loc_53fe4c:
xor eax, eax
ret
db 090h
.text ends
end
