.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN5CFont20FindSubFontCharacterEch
public loc_7192d2
public loc_7192dd
public loc_7192e4
public loc_7192eb
public loc_7192f2
public loc_7192f9
public loc_719300
public loc_719307
public loc_71930e
public loc_719315
public loc_719320
public loc_71932b
public loc_719336
public loc_719341
public loc_71934c
public loc_719356
.text segment byte public use32 'CODE'
_ZN5CFont20FindSubFontCharacterEch:
cmp byte ptr [esp + 8], 1
mov al, byte ptr [esp + 4]
jne short loc_7192f9
cmp al, 01Ah
jne short loc_7192d2
mov al, 09Ah
ret
loc_7192d2:
cmp al, 8
jb short loc_7192dd
cmp al, 9
ja short loc_7192dd
add al, 056h
ret
loc_7192dd:
cmp al, 4
jne short loc_7192e4
mov al, 05Dh
ret
loc_7192e4:
cmp al, 7
jne short loc_7192eb
mov al, 0CEh
ret
loc_7192eb:
cmp al, 0Eh
jne short loc_7192f2
mov al, 0CFh
ret
loc_7192f2:
cmp al, 1
jne short loc_7192f9
mov al, 0D0h
ret
loc_7192f9:
cmp al, 08Fh
jne short loc_719300
mov al, 0CDh
ret
loc_719300:
cmp al, 01Fh
jne short loc_719307
mov al, 05Bh
ret
loc_719307:
cmp al, 6
jne short loc_71930e
mov al, 0Ah
ret
loc_71930e:
cmp al, 03Eh
jne short loc_719315
mov al, 020h
ret
loc_719315:
cmp al, 010h
jb short loc_719320
cmp al, 019h
ja short loc_719320
add al, 080h
ret
loc_719320:
cmp al, 021h
jb short loc_71932b
cmp al, 03Ah
ja short loc_71932b
add al, 07Ah
ret
loc_71932b:
cmp al, 041h
jb short loc_719336
cmp al, 05Ah
ja short loc_719336
add al, 05Ah
ret
loc_719336:
cmp al, 060h
jb short loc_719341
cmp al, 076h
ja short loc_719341
add al, 055h
ret
loc_719341:
cmp al, 077h
jb short loc_71934c
cmp al, 08Ch
ja short loc_71934c
add al, 03Eh
ret
loc_71934c:
cmp al, 08Dh
jb short loc_719356
cmp al, 08Eh
ja short loc_719356
mov al, 0CCh
loc_719356:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
