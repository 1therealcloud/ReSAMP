.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c9e0c4:byte
public _sub_403C88
public loc_403cda
public loc_403cdd
public loc_403cde
public loc_403ce2
public loc_403cfc
public loc_403d05
.text segment byte public use32 'CODE'
_sub_403C88:
cmp bh, 028h
je short loc_403ce2
cmp bh, 028h
jb short loc_403cdd
cmp bh, 030h
jbe short loc_403cda
cmp bh, 035h
je short loc_403cda
cmp bh, 034h
je short loc_403cda
cmp bh, 055h
je short loc_403cda
cmp bh, 060h
je short loc_403cda
cmp bh, 064h
je short loc_403cda
cmp bh, 078h
je short loc_403cda
cmp bh, 079h
je short loc_403cda
cmp bh, 07Dh
je short loc_403cda
cmp bh, 065h
je short loc_403cda
cmp bh, 066h
je short loc_403cda
cmp bh, 058h
je short loc_403cda
cmp bh, 059h
je short loc_403cda
cmp bh, 068h
je short loc_403cda
jmp short loc_403cdd
loc_403cda:
clc
jmp short loc_403cde
loc_403cdd:
stc
loc_403cde:
jae short loc_403cfc
jmp short loc_403d05
loc_403ce2:
cmp word ptr ds:[unk_c9e0c4], 0
je short loc_403d05
xor eax, eax
mov ax, word ptr ds:[unk_c9e0c4]
xor ebx, ebx
xor ecx, ecx
xor edx, edx
stc
ret
loc_403cfc:
mov word ptr ds:[unk_c9e0c4], 0
loc_403d05:
clc
ret
.text ends
end
