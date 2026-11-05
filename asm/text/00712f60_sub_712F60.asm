.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_b7cb11:byte
public _sub_712F60
.text segment byte public use32 'CODE'
_sub_712F60:
mov al, byte ptr ds:[unk_b7cb11]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
