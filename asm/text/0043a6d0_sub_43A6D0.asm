.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK11CEventGroup14GetEventOfTypeEi:near
public _sub_43A6D0
.text segment byte public use32 'CODE'
_sub_43A6D0:
add ecx, 068h
jmp near ptr _ZNK11CEventGroup14GetEventOfTypeEi
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
