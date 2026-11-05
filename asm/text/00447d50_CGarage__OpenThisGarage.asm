.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CGarage__OpenThisGarage
public loc_447d5f
public loc_447d63
.text segment byte public use32 'CODE'
CGarage__OpenThisGarage:
mov al, byte ptr [ecx + 04Dh]
test al, al
je short loc_447d5f
cmp al, 2
je short loc_447d5f
cmp al, 5
jne short loc_447d63
loc_447d5f:
mov byte ptr [ecx + 04Dh], 3
loc_447d63:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
