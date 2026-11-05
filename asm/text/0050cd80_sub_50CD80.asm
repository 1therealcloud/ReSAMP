.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8a5b14:byte
extern unk_8a5b15:byte
extern unk_8a5b17:byte
public _sub_50CD80
.text segment byte public use32 'CODE'
_sub_50CD80:
mov al, 1
mov byte ptr ds:[unk_8a5b14], al
mov byte ptr ds:[unk_8a5b15], al
mov byte ptr ds:[unk_8a5b17], al
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
