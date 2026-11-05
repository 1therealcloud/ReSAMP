.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN13CPedModelInfo12GetModelTypeEv
.text segment byte public use32 'CODE'
_ZN13CPedModelInfo12GetModelTypeEv:
mov al, 7
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
