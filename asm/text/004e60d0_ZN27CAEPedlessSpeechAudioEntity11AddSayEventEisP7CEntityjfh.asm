.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPedSound__SetDelayForNextAudio:near
extern CVector__MagnitudeSqr:near
extern CVector__Sub:near
extern _ZN10CGameLogic9GameStateE:byte
extern _ZN10CStreaming10IsVeryBusyEv:near
extern _ZN10CStreaming21ms_numModelsRequestedE:byte
extern _ZN14CAEAudioEntity20m_pAudioEventVolumesE:byte
extern _ZN15CAEAudioUtility18ResolveProbabilityEf:near
extern _ZN21CAEVehicleAudioEntity25s_pPlayerAttachedForRadioE:byte
extern _ZN23CAEPedSpeechAudioEntity17LoadAndPlaySpeechEj:near
extern _ZN23CAEPedSpeechAudioEntity18GetSoundAndBankIDsEsPs:near
extern _ZN23CAEPedSpeechAudioEntity20s_bAllSpeechDisabledE:byte
extern _ZN23CAEPedSpeechAudioEntity36IsGlobalContextImportantForStreamingEs:near
extern _ZN23CAEPedSpeechAudioEntity37IsGlobalContextImportantForWidescreenEs:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern sub_4e5f10:near
extern unk_8599b8:byte
extern unk_b6f02c:byte
extern unk_b6f03c:byte
extern unk_b6f065:byte
public _ZN27CAEPedlessSpeechAudioEntity11AddSayEventEisP7CEntityjfhhh
public loc_4e60ed
public loc_4e6104
public loc_4e6112
public loc_4e6139
public loc_4e616c
public loc_4e61be
public loc_4e61cc
public loc_4e61de
public loc_4e61ef
public loc_4e61fb
public loc_4e61fe
public loc_4e628a
.text segment byte public use32 'CODE'
_ZN27CAEPedlessSpeechAudioEntity11AddSayEventEisP7CEntityjfhhh:
sub esp, 018h
push ebx
push esi
mov esi, ecx
mov al, byte ptr [esi + 090h]
test al, al
jne short loc_4e60ed
pop esi
mov ax, 0FFFFh
pop ebx
add esp, 018h
ret 020h
loc_4e60ed:
push ebp
push edi
mov edi, dword ptr [esp + 034h]
test edi, edi
je near ptr loc_4e61be
mov al, byte ptr ds:[_ZN23CAEPedSpeechAudioEntity20s_bAllSpeechDisabledE]
test al, al
je short loc_4e6112
loc_4e6104:
pop edi
pop ebp
pop esi
mov ax, 0FFFFh
pop ebx
add esp, 018h
ret 020h
loc_4e6112:
mov al, byte ptr [esi + 09Ah]
test al, al
jne short loc_4e6104
mov al, byte ptr ds:[unk_b6f065]
test al, al
mov ebp, dword ptr [esp + 030h]
je short loc_4e6139
push ebp
mov ecx, esi
call near ptr _ZN23CAEPedSpeechAudioEntity37IsGlobalContextImportantForWidescreenEs
test al, al
je near ptr loc_4e61be
loc_4e6139:
cmp byte ptr ds:[_ZN10CGameLogic9GameStateE], 2
je short loc_4e6104
mov eax, dword ptr [esp + 03Ch]
push eax
call near ptr _ZN15CAEAudioUtility18ResolveProbabilityEf
add esp, 4
test al, al
je short loc_4e61be
cmp dword ptr [esp + 02Ch], 034h
jne short loc_4e61be
mov al, byte ptr [esi + 099h]
test al, al
je short loc_4e616c
mov al, byte ptr [esp + 040h]
test al, al
je short loc_4e6104
loc_4e616c:
mov al, byte ptr [esi + 098h]
test al, al
jne short loc_4e6104
movsx eax, bp
cmp eax, 0ADh
jl short loc_4e61be
cmp eax, 0AFh
jg short loc_4e61be
push ebp
mov ecx, esi
mov word ptr [esi + 092h], 4
mov word ptr [esi + 094h], 0Ah
call near ptr _ZN23CAEPedSpeechAudioEntity36IsGlobalContextImportantForStreamingEs
test al, al
jne short loc_4e61cc
mov al, byte ptr [esp + 044h]
test al, al
jne short loc_4e61cc
mov al, byte ptr [esp + 048h]
test al, al
jne short loc_4e61cc
call near ptr _ZN10CStreaming10IsVeryBusyEv
test al, al
je short loc_4e61de
loc_4e61be:
pop edi
pop ebp
pop esi
db 066h,0Dh,0FFh,0FFh ; or ax, 0xffff
pop ebx
add esp, 018h
ret 020h
loc_4e61cc:
cmp dword ptr ds:[_ZN10CStreaming21ms_numModelsRequestedE], 0Fh
jle short loc_4e61de
mov eax, dword ptr ds:[_ZN21CAEVehicleAudioEntity25s_pPlayerAttachedForRadioE]
test eax, eax
jne short loc_4e61be
loc_4e61de:
mov eax, dword ptr ds:[unk_b6f03c]
test eax, eax
lea ecx, [eax + 030h]
jne short loc_4e61ef
mov ecx, offset unk_b6f02c
loc_4e61ef:
mov eax, dword ptr [edi + 014h]
test eax, eax
je short loc_4e61fb
add eax, 030h
jmp short loc_4e61fe
loc_4e61fb:
lea eax, [edi + 4]
loc_4e61fe:
push ecx
push eax
lea ecx, [esp + 024h]
push ecx
call near ptr CVector__Sub
mov edx, dword ptr [eax]
mov ecx, dword ptr [eax + 4]
mov dword ptr [esp + 01Ch], edx
mov edx, dword ptr [eax + 8]
mov dword ptr [esp + 020h], ecx
add esp, 0Ch
lea ecx, [esp + 010h]
mov dword ptr [esp + 018h], edx
call near ptr CVector__MagnitudeSqr
fcomp dword ptr ds:[unk_8599b8]
fnstsw ax
test ah, 041h
je short loc_4e61be
push ebp
mov ecx, esi
call near ptr sub_4e5f10
test ax, ax
mov dword ptr [esp + 030h], eax
jl near ptr loc_4e61be
db 066h,03Dh,05h,00h ; cmp ax, 5
jge near ptr loc_4e61be
lea eax, [esp + 040h]
push eax
push ebp
mov ecx, esi
call near ptr _ZN23CAEPedSpeechAudioEntity18GetSoundAndBankIDsEsPs
mov ebx, eax
test bx, bx
jl near ptr loc_4e61be
mov ecx, dword ptr [esi + 0114h]
test ecx, ecx
lea edi, [esi + 0114h]
je short loc_4e628a
push edi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
mov dword ptr [edi], 0
loc_4e628a:
mov ecx, dword ptr [esp + 034h]
push edi
mov dword ptr [edi], ecx
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
push ebp
mov ecx, esi
call near ptr CPedSound__SetDelayForNextAudio
mov ecx, dword ptr ds:[_ZN14CAEAudioEntity20m_pAudioEventVolumesE]
movsx edx, byte ptr [ecx + 034h]
mov al, byte ptr [esp + 048h]
mov cl, byte ptr [esp + 044h]
mov dword ptr [esp + 040h], edx
mov dx, word ptr [esp + 030h]
fild dword ptr [esp + 040h]
mov byte ptr [esi + 09Bh], al
mov eax, dword ptr [esp + 038h]
mov byte ptr [esi + 09Ch], cl
push eax
fstp dword ptr [esi + 0ACh]
mov ecx, esi
mov word ptr [esi + 0A8h], dx
mov byte ptr [esi + 098h], 1
mov word ptr [esi + 0B0h], bp
call near ptr _ZN23CAEPedSpeechAudioEntity17LoadAndPlaySpeechEj
pop edi
pop ebp
pop esi
mov ax, bx
pop ebx
add esp, 018h
ret 020h
db 090h,090h,090h
.text ends
end
