.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern FrontEndMenuManager:byte
extern _ZN12CMenuManagerD2Ev:near
public unknown_libname_178
.text segment byte public use32 'CODE'
unknown_libname_178:
mov ecx, offset FrontEndMenuManager
jmp near ptr _ZN12CMenuManagerD2Ev
db 090h,090h,090h,090h,090h,090h
.text ends
end
