.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer13ms_fTimeScaleE:byte
public _sub_4383E0
.text segment byte public use32 'CODE'
_sub_4383E0:
fld dword ptr ds:[_ZN6CTimer13ms_fTimeScaleE]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
