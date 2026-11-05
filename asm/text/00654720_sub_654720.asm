.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_654720
public loc_654739
public loc_65473b
.text segment byte public use32 'CODE'
sub_654720:
mov dl, byte ptr [ecx + 0Dh]
mov al, 1
db 084h,0D0h ; test al, dl
je short loc_654739
mov ecx, dword ptr [ecx + 01Ch]
test ecx, ecx
je short loc_654739
test byte ptr [ecx + 0429h], 4
jne short loc_65473b
loc_654739:
xor al, al
loc_65473b:
ret
db 090h,090h,090h,090h
.text ends
end
