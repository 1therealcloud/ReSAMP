.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CPools13ms_pDummyPoolE:byte
public _sub_404580
.text segment byte public use32 'CODE'
_sub_404580:
mov eax, dword ptr ds:[_ZN6CPools13ms_pDummyPoolE]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
