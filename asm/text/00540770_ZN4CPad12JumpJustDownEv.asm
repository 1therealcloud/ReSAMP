.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN4CPad12JumpJustDownEv
public loc_540784
public loc_540787
public loc_54079b
.text segment byte public use32 'CODE'
_ZN4CPad12JumpJustDownEv:
cmp word ptr [ecx + 010Eh], 0
jne short loc_540784
mov al, byte ptr [ecx + 011Eh]
test al, al
je short loc_540787
loc_540784:
xor al, al
ret
loc_540787:
cmp word ptr [ecx + 01Ch], 0
je short loc_54079b
cmp word ptr [ecx + 04Ch], 0
jne short loc_54079b
mov eax, 1
ret
loc_54079b:
xor eax, eax
ret
db 090h,090h
.text ends
end
