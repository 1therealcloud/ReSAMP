.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern dummy_4EC020:near
public sub_5072d0
.text segment byte public use32 'CODE'
sub_5072d0:
add ecx, 02A0h
jmp near ptr dummy_4EC020
db 090h,090h,090h,090h,090h
.text ends
end
