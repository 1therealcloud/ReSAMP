.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10ListItem_cD2Ev:near
public Interior_stuff_dtor
.text segment byte public use32 'CODE'
Interior_stuff_dtor:
jmp near ptr _ZN10ListItem_cD2Ev
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
