.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8e3fa8:byte
public dummy_4045E0
.text segment byte public use32 'CODE'
dummy_4045E0:
mov byte ptr ds:[unk_8e3fa8], 0
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
