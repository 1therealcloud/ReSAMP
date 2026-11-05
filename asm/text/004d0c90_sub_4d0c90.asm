.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_4d0c90
public loc_4d0cab
public loc_4d0cb3
public loc_4d0cc7
.text segment byte public use32 'CODE'
sub_4d0c90:
mov al, byte ptr [esp + 4]
test al, al
je short loc_4d0cb3
mov al, byte ptr [ecx + 4]
shr al, 1
test al, 1
movsx eax, word ptr [ecx + 6]
je short loc_4d0cab
shl eax, 4
ret 4
loc_4d0cab:
lea eax, [eax + eax*4]
shl eax, 1
ret 4
loc_4d0cb3:
mov dl, byte ptr [ecx + 4]
movsx eax, word ptr [ecx + 6]
shr dl, 1
test dl, 1
je short loc_4d0cc7
shl eax, 5
ret 4
loc_4d0cc7:
lea eax, [eax + eax*4]
shl eax, 2
ret 4
.text ends
end
