.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_6674F0
.text segment byte public use32 'CODE'
_sub_6674F0:
mov al, byte ptr [ecx + 01Ch]
and al, 0Fh
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
