.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern Pads:byte
extern unk_b736f8:byte
public _ZN4CPad18GetAnaloguePadLeftEv
public loc_5409ce
.text segment byte public use32 'CODE'
_ZN4CPad18GetAnaloguePadLeftEv:
mov eax, dword ptr ds:[Pads]
db 066h,03Dh,0F1h,0FFh ; cmp ax, 0xfff1
jge short loc_5409ce
cmp word ptr ds:[unk_b736f8], -5
jl short loc_5409ce
mov word ptr ds:[unk_b736f8], ax
mov al, 1
ret
loc_5409ce:
mov word ptr ds:[unk_b736f8], ax
xor al, al
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
