.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN6CPlane20SetupDamageAfterLoadEv
.text segment byte public use32 'CODE'
_ZN6CPlane20SetupDamageAfterLoadEv:
and byte ptr [ecx + 042Ah], 0FEh
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
