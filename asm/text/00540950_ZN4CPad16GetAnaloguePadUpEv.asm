.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?savedUpDownKeyState:byte
extern unk_b7345a:byte
public _ZN4CPad16GetAnaloguePadUpEv
public loc_54096f
.text segment byte public use32 'CODE'
_ZN4CPad16GetAnaloguePadUpEv:
mov ax, word ptr ds:[unk_b7345a]
db 066h,03Dh,0F1h,0FFh ; cmp ax, 0xfff1
jge short loc_54096f
cmp word ptr ds:[?savedUpDownKeyState], -5
jl short loc_54096f
mov word ptr ds:[?savedUpDownKeyState], ax
mov al, 1
ret
loc_54096f:
mov word ptr ds:[?savedUpDownKeyState], ax
xor al, al
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
