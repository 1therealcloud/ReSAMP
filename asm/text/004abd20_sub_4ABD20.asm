.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern dummy_4B8CA0:near
public _sub_4ABD20
.text segment byte public use32 'CODE'
_sub_4ABD20:
add ecx, 4
jmp near ptr dummy_4B8CA0
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
