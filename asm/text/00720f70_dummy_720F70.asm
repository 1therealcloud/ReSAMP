.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CMatrixD2Ev:near
public dummy_720F70
.text segment byte public use32 'CODE'
dummy_720F70:
jmp near ptr _ZN7CMatrixD2Ev
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
