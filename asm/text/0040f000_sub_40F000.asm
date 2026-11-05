.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CPools16ms_pColModelPoolE:byte
public _sub_40F000
.text segment byte public use32 'CODE'
_sub_40F000:
mov eax, dword ptr ds:[_ZN6CPools16ms_pColModelPoolE]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
