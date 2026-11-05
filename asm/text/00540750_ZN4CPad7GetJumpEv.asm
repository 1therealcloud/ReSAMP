.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN4CPad7GetJumpEv
public loc_540764
public loc_540767
.text segment byte public use32 'CODE'
_ZN4CPad7GetJumpEv:
cmp word ptr [ecx + 010Eh], 0
jne short loc_540764
mov al, byte ptr [ecx + 011Eh]
test al, al
je short loc_540767
loc_540764:
xor al, al
ret
loc_540767:
cmp word ptr [ecx + 01Ch], 0
setne al
ret
.text ends
end
