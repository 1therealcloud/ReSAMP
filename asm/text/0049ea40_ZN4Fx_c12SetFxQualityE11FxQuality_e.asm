.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN4Fx_c12SetFxQualityE11FxQuality_e
.text segment byte public use32 'CODE'
_ZN4Fx_c12SetFxQualityE11FxQuality_e:
mov eax, dword ptr [esp + 4]
mov dword ptr [ecx + 054h], eax
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
