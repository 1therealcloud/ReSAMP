.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_858b8c:byte
extern unk_858f50:byte
extern unk_858f54:byte
public sub_424130
public loc_424147
public loc_42414e
public loc_424155
.text segment byte public use32 'CODE'
sub_424130:
mov al, byte ptr [esp + 4]
cmp al, 0FFh
je short loc_424155
test al, al
je short loc_42414e
cmp al, 2
je short loc_424147
fld dword ptr ds:[fOne]
ret
loc_424147:
fld dword ptr ds:[unk_858f54]
ret
loc_42414e:
fld dword ptr ds:[unk_858f50]
ret
loc_424155:
fld dword ptr ds:[unk_858b8c]
ret
db 090h,090h,090h,090h
.text ends
end
