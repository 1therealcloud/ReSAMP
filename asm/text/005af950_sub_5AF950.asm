.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_5AF950
.text segment byte public use32 'CODE'
_sub_5AF950:
and byte ptr [ecx + 010Eh], 07Fh
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
