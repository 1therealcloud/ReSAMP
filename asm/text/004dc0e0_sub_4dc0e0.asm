.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AEAudioHardware:byte
extern _ZN16CAEAudioHardware16GetTrackPlayTimeEv:near
extern _ZN16CAEAudioHardware7ServiceEv:near
extern _ZN23CAECutsceneTrackManager7ServiceEi:near
public sub_4dc0e0
public loc_4dc100
public loc_4dc122
.text segment byte public use32 'CODE'
sub_4dc0e0:
push esi
mov esi, ecx
movsx ecx, word ptr [esp + 8]
xor eax, eax
mov dword ptr [esi + 0Ch], ecx
cmp byte ptr [esp + 0Ch], al
mov dword ptr [esi + 014h], eax
mov dword ptr [esi + 8], eax
je short loc_4dc122
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_4dc100:
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware16GetTrackPlayTimeEv
push eax
mov ecx, esi
call near ptr _ZN23CAECutsceneTrackManager7ServiceEi
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware7ServiceEv
cmp dword ptr [esi + 8], 2
jne short loc_4dc100
loc_4dc122:
pop esi
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
