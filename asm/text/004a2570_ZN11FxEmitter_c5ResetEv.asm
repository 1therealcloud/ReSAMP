.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN11FxEmitter_c5ResetEv
.text segment byte public use32 'CODE'
_ZN11FxEmitter_c5ResetEv:
mov dword ptr [ecx + 010h], 0
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
