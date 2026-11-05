.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN15CMatrixLinkListD2Ev:near
extern gMatrixList:byte
public deinit_MatrixLinkList
.text segment byte public use32 'CODE'
deinit_MatrixLinkList:
mov ecx, offset gMatrixList
jmp near ptr _ZN15CMatrixLinkListD2Ev
db 090h,090h,090h,090h,090h,090h
.text ends
end
