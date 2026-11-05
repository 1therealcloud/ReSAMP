.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ModelPedsData__destructor:near
extern pedModels:byte
public sub_8562b0
.text segment byte public use32 'CODE'
sub_8562b0:
mov ecx, offset pedModels
jmp near ptr ModelPedsData__destructor
db 090h,090h,090h,090h,090h,090h
.text ends
end
