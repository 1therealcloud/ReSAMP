.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CAutomobile15ResetSuspensionEv:near
public _ZN9CQuadBike15ResetSuspensionEv
.text segment byte public use32 'CODE'
_ZN9CQuadBike15ResetSuspensionEv:
jmp near ptr _ZN11CAutomobile15ResetSuspensionEv
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
