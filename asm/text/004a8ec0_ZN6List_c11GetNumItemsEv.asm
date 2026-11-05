.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN6List_c11GetNumItemsEv
.text segment byte public use32 'CODE'
_ZN6List_c11GetNumItemsEv:
mov eax, dword ptr [ecx + 8]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
