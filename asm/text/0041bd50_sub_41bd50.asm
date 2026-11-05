.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer12ms_fTimeStepE:byte
public sub_41bd50
.text segment byte public use32 'CODE'
sub_41bd50:
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
