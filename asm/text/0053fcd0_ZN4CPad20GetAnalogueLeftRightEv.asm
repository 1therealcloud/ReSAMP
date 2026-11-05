.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN4CPad20GetAnalogueLeftRightEv
public loc_53fce4
public loc_53fd00
public loc_53fd0a
public loc_53fd13
public loc_53fd18
public loc_53fd1b
public loc_53fd20
.text segment byte public use32 'CODE'
_ZN4CPad20GetAnalogueLeftRightEv:
movzx eax, word ptr [ecx + 010Ah]
cmp eax, 3
push esi
db 077h,03Bh ; ja 0x53fd18
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x53fd20]
dd offset loc_53fd20
loc_53fce4:
mov si, word ptr [ecx]
movsx eax, word ptr [ecx + 016h]
movsx ecx, word ptr [ecx + 014h]
sub eax, ecx
cdq
sub eax, edx
sar eax, 1
test si, si
movsx edx, si
jge short loc_53fd00
neg edx
loc_53fd00:
test ax, ax
movsx ecx, ax
jge short loc_53fd0a
neg ecx
loc_53fd0a:
cmp edx, ecx
jle short loc_53fd1b
mov ax, si
pop esi
ret
loc_53fd13:
mov ax, word ptr [ecx]
pop esi
ret
loc_53fd18:
xor ax, ax
loc_53fd1b:
pop esi
ret
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_53fd20:
dd offset loc_53fce4
dd offset loc_53fd13
dd offset loc_53fce4
dd offset loc_53fd13
.text ends
end
