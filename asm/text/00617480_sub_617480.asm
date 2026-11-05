.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6List_c11GetNumItemsEv:near
public _sub_617480
.text segment byte public use32 'CODE'
_sub_617480:
add ecx, 04C00h
jmp near ptr _ZN6List_c11GetNumItemsEv
db 090h,090h,090h,090h,090h
.text ends
end
