.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c71a78:byte
public _ZN5CFont10SetJustifyEh
.text segment byte public use32 'CODE'
_ZN5CFont10SetJustifyEh:
mov al, byte ptr [esp + 4]
mov byte ptr ds:[unk_c71a78], al
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
