.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AEAudioHardware:byte
extern _ZN16CAEAudioHardware29SetEffectsMasterScalingFactorEf:near
extern unk_85a7d4:byte
public _ZN12CAudioEngine22SetEffectsMasterVolumeEa
.text segment byte public use32 'CODE'
_ZN12CAudioEngine22SetEffectsMasterVolumeEa:
movsx eax, byte ptr [esp + 4]
mov dword ptr [esp + 4], eax
push ecx
mov ecx, offset AEAudioHardware
fild dword ptr [esp + 8]
fmul dword ptr ds:[unk_85a7d4]
fstp dword ptr [esp]
call near ptr _ZN16CAEAudioHardware29SetEffectsMasterScalingFactorEf
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
