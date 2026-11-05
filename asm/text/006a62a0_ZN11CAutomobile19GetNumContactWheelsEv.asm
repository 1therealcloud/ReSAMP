.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN11CAutomobile19GetNumContactWheelsEv
.text segment byte public use32 'CODE'
_ZN11CAutomobile19GetNumContactWheelsEv:
movzx eax, byte ptr [ecx + 0960h]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
