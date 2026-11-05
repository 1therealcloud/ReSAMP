.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CFireManagerD2Ev:near
extern gFireManager:byte
public unknown_libname_173
.text segment byte public use32 'CODE'
unknown_libname_173:
mov ecx, offset gFireManager
jmp near ptr _ZN12CFireManagerD2Ev
db 090h,090h,090h,090h,090h,090h
.text ends
end
