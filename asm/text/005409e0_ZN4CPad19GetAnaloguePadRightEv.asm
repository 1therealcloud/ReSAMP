.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern Pads:byte
extern unk_b736fc:byte
public _ZN4CPad19GetAnaloguePadRightEv
public loc_5409fe
.text segment byte public use32 'CODE'
_ZN4CPad19GetAnaloguePadRightEv:
mov eax, dword ptr ds:[Pads]
db 066h,03Dh,0Fh,00h ; cmp ax, 0xf
jle short loc_5409fe
cmp word ptr ds:[unk_b736fc], 5
jg short loc_5409fe
mov word ptr ds:[unk_b736fc], ax
mov al, 1
ret
loc_5409fe:
mov word ptr ds:[unk_b736fc], ax
xor al, al
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
