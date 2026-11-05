.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN15CMatrixLinkListC2Ev:near
extern _atexit:near
extern deinit_MatrixLinkList:near
extern gMatrixList:byte
public init_MatrixLinkList
.text segment byte public use32 'CODE'
init_MatrixLinkList:
mov ecx, offset gMatrixList
call near ptr _ZN15CMatrixLinkListC2Ev
push offset deinit_MatrixLinkList
call near ptr _atexit
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
