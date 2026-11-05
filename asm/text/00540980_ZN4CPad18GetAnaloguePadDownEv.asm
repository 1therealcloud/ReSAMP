.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_b7345a:byte
extern unk_b736f4:byte
public _ZN4CPad18GetAnaloguePadDownEv
public loc_54099f
.text segment byte public use32 'CODE'
_ZN4CPad18GetAnaloguePadDownEv:
mov ax, word ptr ds:[unk_b7345a]
db 066h,03Dh,0Fh,00h ; cmp ax, 0xf
jle short loc_54099f
cmp word ptr ds:[unk_b736f4], 5
jg short loc_54099f
mov word ptr ds:[unk_b736f4], ax
mov al, 1
ret
loc_54099f:
mov word ptr ds:[unk_b736f4], ax
xor al, al
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
