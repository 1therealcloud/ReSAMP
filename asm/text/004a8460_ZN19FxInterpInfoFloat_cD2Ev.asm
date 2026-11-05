.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZTV14FxInterpInfo_c:byte
public _ZN19FxInterpInfoFloat_cD2Ev
.text segment byte public use32 'CODE'
_ZN19FxInterpInfoFloat_cD2Ev:
mov dword ptr [ecx], offset _ZTV14FxInterpInfo_c
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
