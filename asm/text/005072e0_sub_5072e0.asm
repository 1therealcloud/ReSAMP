.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_4ec4d0:near
public sub_5072e0
.text segment byte public use32 'CODE'
sub_5072e0:
add ecx, 02A0h
jmp near ptr sub_4ec4d0
db 090h,090h,090h,090h,090h
.text ends
end
