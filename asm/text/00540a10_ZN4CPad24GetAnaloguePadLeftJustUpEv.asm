.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern Pads:byte
extern unk_b73700:byte
public _ZN4CPad24GetAnaloguePadLeftJustUpEv
public loc_540a2c
.text segment byte public use32 'CODE'
_ZN4CPad24GetAnaloguePadLeftJustUpEv:
mov eax, dword ptr ds:[Pads]
test ax, ax
jne short loc_540a2c
cmp word ptr ds:[unk_b73700], ax
jge short loc_540a2c
mov word ptr ds:[unk_b73700], ax
mov al, 1
ret
loc_540a2c:
mov word ptr ds:[unk_b73700], ax
xor al, al
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
