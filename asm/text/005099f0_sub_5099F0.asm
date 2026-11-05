.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_b5f853:byte
public _sub_5099F0
.text segment byte public use32 'CODE'
_sub_5099F0:
mov al, byte ptr ds:[unk_b5f853]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
