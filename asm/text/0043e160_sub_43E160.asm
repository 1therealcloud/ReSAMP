.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_43E160
.text segment byte public use32 'CODE'
_sub_43E160:
and byte ptr [ecx + 010Eh], 0F7h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
