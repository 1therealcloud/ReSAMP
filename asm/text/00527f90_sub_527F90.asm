.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_520e40:near
public _sub_527F90
.text segment byte public use32 'CODE'
_sub_527F90:
push 0
call near ptr sub_520e40
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
