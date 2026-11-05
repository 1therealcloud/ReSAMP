.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer15ms_fOldTimeStepE:byte
public _sub_4859A0
.text segment byte public use32 'CODE'
_sub_4859A0:
fld dword ptr ds:[_ZN6CTimer15ms_fOldTimeStepE]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
