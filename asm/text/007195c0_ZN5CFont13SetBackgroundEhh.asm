.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c71a7b:byte
extern unk_c71a7c:byte
public _ZN5CFont13SetBackgroundEhh
.text segment byte public use32 'CODE'
_ZN5CFont13SetBackgroundEhh:
mov al, byte ptr [esp + 4]
mov cl, byte ptr [esp + 8]
mov byte ptr ds:[unk_c71a7b], al
mov byte ptr ds:[unk_c71a7c], cl
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
