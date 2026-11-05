.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z15psWindowSetTextPKc:near
public _Z15RsWindowSetTextPKc
.text segment byte public use32 'CODE'
_Z15RsWindowSetTextPKc:
jmp near ptr _Z15psWindowSetTextPKc
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
