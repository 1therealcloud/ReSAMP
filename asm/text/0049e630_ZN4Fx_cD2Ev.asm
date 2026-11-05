.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6List_cD2Ev:near
public _ZN4Fx_cD2Ev
.text segment byte public use32 'CODE'
_ZN4Fx_cD2Ev:
add ecx, 044h
jmp near ptr _ZN6List_cD2Ev
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
