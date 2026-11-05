.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN4CPad17GetAnalogueUpDownEv
public loc_53fd84
public loc_53fda1
public loc_53fdab
public loc_53fdb4
public loc_53fdba
public loc_53fdbd
public loc_53fdc0
.text segment byte public use32 'CODE'
_ZN4CPad17GetAnalogueUpDownEv:
movzx eax, word ptr [ecx + 010Ah]
cmp eax, 3
push esi
db 077h,03Dh ; ja 0x53fdba
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x53fdc0]
dd offset loc_53fdc0
loc_53fd84:
mov si, word ptr [ecx + 2]
movsx eax, word ptr [ecx + 012h]
movsx ecx, word ptr [ecx + 010h]
sub eax, ecx
cdq
sub eax, edx
sar eax, 1
test si, si
movsx edx, si
jge short loc_53fda1
neg edx
loc_53fda1:
test ax, ax
movsx ecx, ax
jge short loc_53fdab
neg ecx
loc_53fdab:
cmp edx, ecx
jle short loc_53fdbd
mov ax, si
pop esi
ret
loc_53fdb4:
mov ax, word ptr [ecx + 2]
pop esi
ret
loc_53fdba:
xor ax, ax
loc_53fdbd:
pop esi
ret
nop
loc_53fdc0:
dd offset loc_53fd84
dd offset loc_53fdb4
dd offset loc_53fd84
dd offset loc_53fdb4
.text ends
end
