.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CAutomobile17ProcessSuspensionEv:near
public _ZN9CQuadBike17ProcessSuspensionEv
.text segment byte public use32 'CODE'
_ZN9CQuadBike17ProcessSuspensionEv:
jmp near ptr _ZN11CAutomobile17ProcessSuspensionEv
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
