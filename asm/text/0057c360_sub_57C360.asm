.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_b73174:byte
extern unk_b733e4:byte
public _sub_57C360
public loc_57c377
.text segment byte public use32 'CODE'
_sub_57C360:
cmp word ptr ds:[unk_b733e4], 0
je short loc_57c377
cmp word ptr ds:[unk_b73174], 0
jne short loc_57c377
mov al, 1
ret
loc_57c377:
xor al, al
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
