.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_5a7f30
public loc_5a7f40
public loc_5a7f43
public loc_5a7f49
public loc_5a7f4f
public loc_5a7f55
public loc_5a7f5b
public loc_5a7f61
public loc_5a7f67
public loc_5a7f6d
public loc_5a7f73
public loc_5a7f7c
.text segment byte public use32 'CODE'
sub_5a7f30:
mov eax, dword ptr [esp + 4]
cmp eax, 9
db 077h,03Ah ; ja 0x5a7f73
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x5a7f7c]
dd offset loc_5a7f7c
loc_5a7f40:
xor eax, eax
ret
loc_5a7f43:
mov eax, 1
ret
loc_5a7f49:
mov eax, 2
ret
loc_5a7f4f:
mov eax, 3
ret
loc_5a7f55:
mov eax, 0Dh
ret
loc_5a7f5b:
mov eax, 0Eh
ret
loc_5a7f61:
mov eax, 0Fh
ret
loc_5a7f67:
mov eax, 010h
ret
loc_5a7f6d:
mov eax, 011h
ret
loc_5a7f73:
mov eax, 012h
ret
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5a7f7c:
dd offset loc_5a7f40
dd offset loc_5a7f43
dd offset loc_5a7f73
dd offset loc_5a7f49
dd offset loc_5a7f4f
dd offset loc_5a7f55
dd offset loc_5a7f5b
dd offset loc_5a7f61
dd offset loc_5a7f67
dd offset loc_5a7f6d
nop
nop
nop
nop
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
