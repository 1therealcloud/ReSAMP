.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AEAudioHardware:byte
extern _ZN15CAEAudioUtility39GetBankAndSoundFromScriptSlotAudioEventEPiS0_S0_i:near
extern _ZN16CAEAudioHardware13LoadSoundBankEts:near
extern _ZN16CAEAudioHardware9LoadSoundEtts:near
extern _ZN20CAEScriptAudioEntity28IsMissionAudioSampleFinishedEh:near
public _ZN20CAEScriptAudioEntity19PreloadMissionAudioEhi
public loc_4ec209
public loc_4ec21c
public loc_4ec262
public loc_4ec264
.text segment byte public use32 'CODE'
_ZN20CAEScriptAudioEntity19PreloadMissionAudioEhi:
sub esp, 0Ch
push ebx
mov ebx, dword ptr [esp + 014h]
cmp bl, 4
push esi
mov esi, ecx
jae near ptr loc_4ec264
push ebx
call near ptr _ZN20CAEScriptAudioEntity28IsMissionAudioSampleFinishedEh
test al, al
je near ptr loc_4ec264
movzx eax, bl
push ebp
mov ecx, eax
push edi
shl ecx, 5
add esi, ecx
push eax
lea edi, [esi + 0ACh]
push edi
lea ebp, [esi + 0A8h]
lea edx, [esp + 02Ch]
push ebp
push edx
call near ptr _ZN15CAEAudioUtility39GetBankAndSoundFromScriptSlotAudioEventEPiS0_S0_i
add esp, 010h
test al, al
je near ptr loc_4ec262
mov eax, dword ptr [edi]
xor ecx, ecx
test eax, eax
movzx ax, bl
jl short loc_4ec209
mov cx, word ptr [edi]
xor edx, edx
mov dx, word ptr [ebp]
add eax, 01Ah
push eax
push ecx
mov ecx, offset AEAudioHardware
push edx
call near ptr _ZN16CAEAudioHardware9LoadSoundEtts
jmp short loc_4ec21c
loc_4ec209:
mov cx, word ptr [ebp]
add eax, 01Ah
push eax
push ecx
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware13LoadSoundBankEts
loc_4ec21c:
mov edx, dword ptr [esp + 024h]
mov dword ptr [esi + 0A4h], edx
mov dword ptr [esi + 09Ch], 0
mov dword ptr [esp + 010h], 0C47A0000h
mov eax, dword ptr [esp + 010h]
add esi, 090h
mov dword ptr [esp + 014h], 0C47A0000h
mov ecx, dword ptr [esp + 014h]
mov dword ptr [esi], eax
mov dword ptr [esp + 018h], 0C47A0000h
mov edx, dword ptr [esp + 018h]
mov dword ptr [esi + 4], ecx
mov dword ptr [esi + 8], edx
loc_4ec262:
pop edi
pop ebp
loc_4ec264:
pop esi
pop ebx
add esp, 0Ch
ret 8
db 090h,090h,090h,090h
.text ends
end
