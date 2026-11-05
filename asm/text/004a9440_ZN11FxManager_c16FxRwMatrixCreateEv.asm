.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN11FxManager_c16FxRwMatrixCreateEv
.text segment byte public use32 'CODE'
_ZN11FxManager_c16FxRwMatrixCreateEv:
mov edx, dword ptr [ecx + 088h]
mov eax, dword ptr [ecx + edx*4 + 08Ch]
inc edx
mov dword ptr [ecx + 088h], edx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
