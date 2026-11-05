.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CShopping15ms_shopContentsE:byte
public _sub_46A5C0
.text segment byte public use32 'CODE'
_sub_46A5C0:
mov eax, dword ptr [esp + 4]
mov eax, dword ptr [eax*4 + _ZN9CShopping15ms_shopContentsE]
ret
db 090h,090h,090h,090h
.text ends
end
