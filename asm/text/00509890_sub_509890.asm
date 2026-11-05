.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_509890
.text segment byte public use32 'CODE'
_sub_509890:
and byte ptr [ecx + 010Eh], 0FEh
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
