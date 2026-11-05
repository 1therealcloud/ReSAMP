.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8e37b4:byte
extern unk_8e37b5:byte
extern unk_8e37b6:byte
extern unk_8e37b7:byte
extern unk_8e37b8:byte
extern unk_8e37b9:byte
extern unk_8e37ba:byte
extern unk_8e37bb:byte
public ___lconv_init
.text segment byte public use32 'CODE'
___lconv_init:
or al, 0FFh
mov byte ptr ds:[unk_8e37b4], al
mov byte ptr ds:[unk_8e37b5], al
mov byte ptr ds:[unk_8e37b6], al
mov byte ptr ds:[unk_8e37b7], al
mov byte ptr ds:[unk_8e37b8], al
mov byte ptr ds:[unk_8e37b9], al
mov byte ptr ds:[unk_8e37ba], al
mov byte ptr ds:[unk_8e37bb], al
xor eax, eax
ret
.text ends
end
