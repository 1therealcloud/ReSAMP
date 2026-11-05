.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN5CDraw7ms_fFOVE:byte
public _sub_509720
.text segment byte public use32 'CODE'
_sub_509720:
fld dword ptr ds:[_ZN5CDraw7ms_fFOVE]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
