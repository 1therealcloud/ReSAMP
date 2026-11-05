.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CPools12ms_pTaskPoolE:byte
public _sub_61A330
.text segment byte public use32 'CODE'
_sub_61A330:
mov eax, dword ptr ds:[_ZN6CPools12ms_pTaskPoolE]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
