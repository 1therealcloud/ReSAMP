.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern dummy_4BC550:near
public _sub_5FE9F0
.text segment byte public use32 'CODE'
_sub_5FE9F0:
add ecx, 4
jmp near ptr dummy_4BC550
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
