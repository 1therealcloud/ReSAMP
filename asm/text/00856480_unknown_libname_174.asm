.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CMatrixD2Ev:near
extern gDummyMatrix:byte
public unknown_libname_174
.text segment byte public use32 'CODE'
unknown_libname_174:
mov ecx, offset gDummyMatrix
jmp near ptr _ZN7CMatrixD2Ev
db 090h,090h,090h,090h,090h,090h
.text ends
end
