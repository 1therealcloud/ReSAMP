.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AEAudioHardware:byte
extern _ZN16CAEAudioHardware11GetBeatInfoEP9tBeatInfo:near
public _ZN12CAudioEngine17IsBeatInfoPresentEv
public loc_5071f4
.text segment byte public use32 'CODE'
_ZN12CAudioEngine17IsBeatInfoPresentEv:
push esi
lea esi, [ecx + 8]
push esi
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware11GetBeatInfoEP9tBeatInfo
test esi, esi
je short loc_5071f4
mov eax, dword ptr [esi + 0A0h]
test eax, eax
je short loc_5071f4
mov eax, 1
pop esi
ret
loc_5071f4:
xor eax, eax
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
