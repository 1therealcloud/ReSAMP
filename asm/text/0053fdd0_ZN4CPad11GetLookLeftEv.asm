.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN4CPad11GetLookLeftEv
public loc_53fdea
public loc_53fdf9
public loc_53fdfc
public loc_53fe0c
.text segment byte public use32 'CODE'
_ZN4CPad11GetLookLeftEv:
cmp word ptr [ecx + 010Eh], 0
jne short loc_53fdf9
mov dx, word ptr [ecx + 0Ah]
test dx, dx
je short loc_53fdea
cmp word ptr [ecx + 03Ah], 0
je short loc_53fdf9
loc_53fdea:
mov ax, word ptr [ecx + 0Eh]
test ax, ax
jne short loc_53fdfc
cmp word ptr [ecx + 03Eh], ax
je short loc_53fdfc
loc_53fdf9:
xor al, al
ret
loc_53fdfc:
test dx, dx
je short loc_53fe0c
test ax, ax
jne short loc_53fe0c
mov eax, 1
ret
loc_53fe0c:
xor eax, eax
ret
db 090h
.text ends
end
