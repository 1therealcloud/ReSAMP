.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN17CTaskSimpleUseGun23PlayerPassiveControlGunEv
public loc_61e0b9
.text segment byte public use32 'CODE'
_ZN17CTaskSimpleUseGun23PlayerPassiveControlGunEv:
mov dl, byte ptr [ecx + 010h]
mov al, 2
db 03Ah,0D0h ; cmp dl, al
mov byte ptr [ecx + 9], 1
jge short loc_61e0b9
cmp byte ptr [ecx + 0Fh], al
jge short loc_61e0b9
mov byte ptr [ecx + 0Fh], 6
mov al, 1
ret
loc_61e0b9:
xor al, al
ret
db 090h,090h,090h,090h
.text ends
end
