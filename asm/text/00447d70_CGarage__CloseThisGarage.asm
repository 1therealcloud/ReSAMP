.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CGarage__CloseThisGarage
public loc_447d7b
public loc_447d7f
.text segment byte public use32 'CODE'
CGarage__CloseThisGarage:
mov al, byte ptr [ecx + 04Dh]
cmp al, 1
je short loc_447d7b
cmp al, 3
jne short loc_447d7f
loc_447d7b:
mov byte ptr [ecx + 04Dh], 2
loc_447d7f:
ret
.text ends
end
