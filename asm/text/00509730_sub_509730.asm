.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN5CDraw15ms_fAspectRatioE:byte
public _sub_509730
.text segment byte public use32 'CODE'
_sub_509730:
fld dword ptr ds:[_ZN5CDraw15ms_fAspectRatioE]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
