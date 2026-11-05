.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_441100
.text segment byte public use32 'CODE'
_sub_441100:
or byte ptr [ecx + 010Fh], 1
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
