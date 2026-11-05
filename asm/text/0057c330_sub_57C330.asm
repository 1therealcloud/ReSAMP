.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_b7315c:byte
extern unk_b7317a:byte
extern unk_b733cc:byte
extern unk_b733ea:byte
public _sub_57C330
public loc_57c344
public loc_57c358
public loc_57c35b
.text segment byte public use32 'CODE'
_sub_57C330:
cmp word ptr ds:[unk_b733cc], 0
jne short loc_57c344
cmp word ptr ds:[unk_b7315c], 0
jne short loc_57c358
loc_57c344:
cmp word ptr ds:[unk_b733ea], 0
jne short loc_57c35b
cmp word ptr ds:[unk_b7317a], 0
je short loc_57c35b
loc_57c358:
mov al, 1
ret
loc_57c35b:
xor al, al
ret
db 090h,090h
.text ends
end
