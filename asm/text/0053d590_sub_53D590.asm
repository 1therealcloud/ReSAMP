.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN5CHeli20NumberOfSearchLightsE:byte
public _sub_53D590
.text segment byte public use32 'CODE'
_sub_53D590:
mov eax, dword ptr ds:[_ZN5CHeli20NumberOfSearchLightsE]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
