.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _IsForeground:near
extern _ZN13CAEBankLoader21UpdateVirtualChannelsEP23tVirtualChannelSettingsPsS2_:near
extern _ZN16CAEAudioHardware21RescaleChannelVolumesEv:near
extern _readAudioStreams:near
extern sub_4d8da0:near
public _ZN16CAEAudioHardware7ServiceEv
public loc_4d989e
public loc_4d98b2
public loc_4d98c8
public loc_4d98e0
public loc_4d98f6
.text segment byte public use32 'CODE'
_ZN16CAEAudioHardware7ServiceEv:
push ebx
push esi
push edi
mov esi, ecx
call near ptr _IsForeground
mov eax, dword ptr [esi + 0E0Ch]
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 044h]
mov ecx, esi
call near ptr _ZN16CAEAudioHardware21RescaleChannelVolumesEv
mov al, byte ptr [esi + 0DA8h]
test al, al
je short loc_4d989e
mov ecx, esi
call near ptr sub_4d8da0
loc_4d989e:
mov edi, 1
cmp word ptr [esi + 08Eh], di
jbe short loc_4d98c8
lea ebx, [esi + 0E68h]
loc_4d98b2:
mov ecx, dword ptr [ebx]
mov edx, dword ptr [ecx]
call dword ptr [edx + 018h]
movzx eax, word ptr [esi + 08Eh]
inc edi
add ebx, 4
cmp edi, eax
jl short loc_4d98b2
loc_4d98c8:
mov edi, 1
cmp word ptr [esi + 08Eh], di
jbe short loc_4d98f6
lea ebx, [esi + 0E68h]
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_4d98e0:
mov ecx, dword ptr [ebx]
mov edx, dword ptr [ecx]
call dword ptr [edx + 4]
movzx eax, word ptr [esi + 08Eh]
inc edi
add ebx, 4
cmp edi, eax
jl short loc_4d98e0
loc_4d98f6:
lea ecx, [esi + 08E0h]
push ecx
mov ecx, dword ptr [esi + 0D98h]
lea edx, [esi + 0B38h]
push edx
lea eax, [esi + 0430h]
push eax
call near ptr _ZN13CAEBankLoader21UpdateVirtualChannelsEP23tVirtualChannelSettingsPsS2_
mov ecx, dword ptr [esi + 0D98h]
pop edi
pop esi
pop ebx
jmp near ptr _readAudioStreams
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
