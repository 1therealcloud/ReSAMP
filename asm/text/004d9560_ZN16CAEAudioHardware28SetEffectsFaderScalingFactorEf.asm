.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN16CAEAudioHardware28SetEffectsFaderScalingFactorEf
.text segment byte public use32 'CODE'
_ZN16CAEAudioHardware28SetEffectsFaderScalingFactorEf:
mov eax, dword ptr [esp + 4]
mov dword ptr [ecx + 041Ch], eax
ret 4
db 090h,090h,090h
.text ends
end
