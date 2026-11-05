.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public __abstract_sw
public loc_8250b4
public loc_8250bc
public loc_8250c4
public loc_8250cc
public loc_8250d4
public loc_8250de
.text segment byte public use32 'CODE'
__abstract_sw:
mov cl, byte ptr [esp + 4]
xor eax, eax
test cl, 1
je short loc_8250b4
push 010h
pop eax
loc_8250b4:
test cl, 4
je short loc_8250bc
or eax, 8
loc_8250bc:
test cl, 8
je short loc_8250c4
or eax, 4
loc_8250c4:
test cl, 010h
je short loc_8250cc
or eax, 2
loc_8250cc:
test cl, 020h
je short loc_8250d4
or eax, 1
loc_8250d4:
test cl, 2
je short loc_8250de
or eax, 080000h
loc_8250de:
ret
.text ends
end
