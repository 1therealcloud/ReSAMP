.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_b7315c:byte
extern unk_b7317a:byte
extern unk_b733cc:byte
extern unk_b733ea:byte
public CPad__isEnterJustPressed
public loc_4d5994
public loc_4d59a8
public loc_4d59ab
.text segment byte public use32 'CODE'
CPad__isEnterJustPressed:
cmp word ptr ds:[unk_b733cc], 0
je short loc_4d5994
cmp word ptr ds:[unk_b7315c], 0
je short loc_4d59a8
loc_4d5994:
cmp word ptr ds:[unk_b733ea], 0
je short loc_4d59ab
cmp word ptr ds:[unk_b7317a], 0
jne short loc_4d59ab
loc_4d59a8:
mov al, 1
ret
loc_4d59ab:
xor al, al
ret
db 090h,090h
.text ends
end
