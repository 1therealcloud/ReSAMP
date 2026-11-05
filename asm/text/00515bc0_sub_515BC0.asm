.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_515200:near
public _sub_515BC0
.text segment byte public use32 'CODE'
_sub_515BC0:
mov byte ptr [ecx + 04Fh], 1
jmp near ptr sub_515200
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
