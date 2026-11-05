.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_b73138:byte
extern unk_b733a8:byte
public _ZN4CPad17GetEscapeJustDownEv
public loc_572dc7
.text segment byte public use32 'CODE'
_ZN4CPad17GetEscapeJustDownEv:
cmp word ptr ds:[unk_b733a8], 0
je short loc_572dc7
cmp word ptr ds:[unk_b73138], 0
jne short loc_572dc7
mov al, 1
ret
loc_572dc7:
xor al, al
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
