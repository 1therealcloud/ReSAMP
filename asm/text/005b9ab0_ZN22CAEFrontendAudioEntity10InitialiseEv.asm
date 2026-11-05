.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AEAudioHardware:byte
extern _ZN15CAEAudioUtility22GetRandomNumberInRangeEii:near
extern _ZN16CAEAudioHardware13LoadSoundBankEts:near
extern _ZN16CAEAudioHardware9LoadSoundEtts:near
public _ZN22CAEFrontendAudioEntity10InitialiseEv
.text segment byte public use32 'CODE'
_ZN22CAEFrontendAudioEntity10InitialiseEv:
push ebx
xor ebx, ebx
push esi
mov esi, ecx
push 1
push 03Ch
mov ecx, offset AEAudioHardware
mov dword ptr [esi + 084h], ebx
mov dword ptr [esi + 088h], ebx
mov dword ptr [esi + 08Ch], ebx
mov word ptr [esi + 080h], bx
mov word ptr [esi + 082h], 01Ch
mov word ptr [esi + 07Eh], 0FFFFh
mov dword ptr [esi + 090h], ebx
mov dword ptr [esi + 094h], ebx
mov byte ptr [esi + 07Ch], bl
mov dword ptr [esi + 098h], ebx
call near ptr _ZN16CAEAudioHardware13LoadSoundBankEts
push ebx
push 03Bh
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware13LoadSoundBankEts
push 02Ah
push 01Ch
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware13LoadSoundBankEts
push 3
push ebx
call near ptr _ZN15CAEAudioUtility22GetRandomNumberInRangeEii
mov byte ptr [esi + 07Dh], al
movsx ax, al
add esp, 8
push 2
mov ecx, offset AEAudioHardware
shl eax, 1
push eax
push 052h
call near ptr _ZN16CAEAudioHardware9LoadSoundEtts
movsx cx, byte ptr [esi + 07Dh]
push 5
lea edx, [ecx + ecx*1 + 1]
push edx
push 052h
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware9LoadSoundEtts
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
