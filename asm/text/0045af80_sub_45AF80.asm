.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_b73419:byte
public _sub_45AF80
.text segment byte public use32 'CODE'
_sub_45AF80:
mov al, byte ptr ds:[unk_b73419]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
