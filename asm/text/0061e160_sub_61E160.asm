.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_61E160
public loc_61e17f
public loc_61e183
.text segment byte public use32 'CODE'
_sub_61E160:
mov al, byte ptr [esp + 8]
test al, al
je short loc_61e17f
mov al, byte ptr [ecx + 038h]
mov dl, byte ptr [esp + 4]
db 03Ah,0C2h ; cmp al, dl
jb short loc_61e183
mov al, dl
mov byte ptr [ecx + 038h], al
mov byte ptr [ecx + 0Bh], 0
ret 8
loc_61e17f:
mov al, byte ptr [esp + 4]
loc_61e183:
mov byte ptr [ecx + 038h], al
mov byte ptr [ecx + 0Bh], 0
ret 8
db 090h,090h,090h
.text ends
end
