.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AEAudioHardware:byte
extern AESoundManager:byte
extern _ZN15CAESoundManager7ServiceEv:near
extern _ZN16CAEAudioHardware28GetEffectsFaderScalingFactorEv:near
extern _ZN16CAEAudioHardware28SetEffectsFaderScalingFactorEf:near
extern unk_858b4c:byte
public _ZN12CAudioEngine18ServiceLoadingTuneEf
public loc_5078ce
public loc_5078d0
.text segment byte public use32 'CODE'
_ZN12CAudioEngine18ServiceLoadingTuneEf:
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware28GetEffectsFaderScalingFactorEv
fld dword ptr [esp + 4]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_5078ce
fadd dword ptr ds:[unk_858b4c]
fcom dword ptr [esp + 4]
fnstsw ax
test ah, 5
jp short loc_5078ce
fstp dword ptr [esp + 4]
jmp short loc_5078d0
loc_5078ce:
fstp st(0)
loc_5078d0:
mov eax, dword ptr [esp + 4]
push eax
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware28SetEffectsFaderScalingFactorEf
mov ecx, offset AESoundManager
call near ptr _ZN15CAESoundManager7ServiceEv
ret 4
db 090h,090h,090h,090h
.text ends
end
