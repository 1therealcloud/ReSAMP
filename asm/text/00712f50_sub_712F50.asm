.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_b7cb10:byte
public _sub_712F50
.text segment byte public use32 'CODE'
_sub_712F50:
mov al, byte ptr ds:[unk_b7cb10]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
