.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AEAudioHardware:byte
extern AudioEngine:byte
extern _ZN12CAudioEngine7ServiceEv:near
extern _ZN16CAEAudioHardware17IsSoundBankLoadedEts:near
extern _ZN16CAEAudioHardware7ServiceEv:near
extern _ZN20CAEWeaponAudioEntity10InitialiseEv:near
extern _ZN22CAEFrontendAudioEntity13AddAudioEventEiff:near
extern _ZN26CAEGlobalWeaponAudioEntityC2Ev:near
extern _Znwj:near
extern _eh_handler_5078f0:near
extern sub_4da050:near
public _ZN12CAudioEngine21InitialisePostLoadingEv
public loc_507958
public loc_50795a
public loc_507970
public loc_507a65
public loc_507a74
.text segment byte public use32 'CODE'
_ZN12CAudioEngine21InitialisePostLoadingEv:
push -1
push offset _eh_handler_5078f0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push 03F800000h
mov esi, ecx
push 0
push 033h
lea ecx, [esi + 0B4h]
call near ptr _ZN22CAEFrontendAudioEntity13AddAudioEventEiff
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine7ServiceEv
lea ecx, [esi + 04BCh]
call near ptr sub_4da050
push 0A8h
call near ptr _Znwj
add esp, 4
mov dword ptr [esp + 4], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_507958
mov ecx, eax
call near ptr _ZN26CAEGlobalWeaponAudioEntityC2Ev
jmp short loc_50795a
loc_507958:
xor eax, eax
loc_50795a:
mov ecx, eax
mov dword ptr [esp + 010h], 0FFFFFFFFh
mov dword ptr [esi + 01E34h], eax
call near ptr _ZN20CAEWeaponAudioEntity10InitialiseEv
pop esi
loc_507970:
push 2
push 027h
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
je near ptr loc_507a65
push 3
push 01Bh
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
je near ptr loc_507a65
push 013h
push 08Ah
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
je near ptr loc_507a65
push 029h
push 0
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
je near ptr loc_507a65
push 0
push 03Bh
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
je near ptr loc_507a65
push 4
push 034h
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
je short loc_507a65
push 5
push 08Fh
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
je short loc_507a65
push 01Fh
push 033h
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
je short loc_507a65
push 6
push 069h
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
je short loc_507a65
push 011h
push 04Ah
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
je short loc_507a65
push 020h
push 080h
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
je short loc_507a65
push 012h
push 0Dh
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
jne short loc_507a74
loc_507a65:
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware7ServiceEv
jmp near ptr loc_507970
loc_507a74:
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
