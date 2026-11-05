.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN10FxSphere_cC2Ev
.text segment byte public use32 'CODE'
_ZN10FxSphere_cC2Ev:
mov eax, ecx
mov dword ptr [eax + 010h], 0
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
