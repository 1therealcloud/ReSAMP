.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CShopping13ms_shopLoadedE:byte
public _sub_463710
.text segment byte public use32 'CODE'
_sub_463710:
mov eax, offset _ZN9CShopping13ms_shopLoadedE
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
