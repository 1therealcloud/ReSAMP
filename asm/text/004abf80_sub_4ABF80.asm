.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CPools13ms_pEventPoolE:byte
public _sub_4ABF80
.text segment byte public use32 'CODE'
_sub_4ABF80:
mov eax, dword ptr ds:[_ZN6CPools13ms_pEventPoolE]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
