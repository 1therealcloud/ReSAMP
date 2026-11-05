.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_4ec270:near
public CAudio__playWav
.text segment byte public use32 'CODE'
CAudio__playWav:
add ecx, 02A0h
jmp near ptr sub_4ec270
db 090h,090h,090h,090h,090h
.text ends
end
