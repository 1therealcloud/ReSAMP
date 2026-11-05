.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPedSound__SetDelayForNextAudio:near
extern CVector__MagnitudeSqr:near
extern CVector__Sub:near
extern _Z13FindPlayerPedi:near
extern _ZN10CGameLogic9GameStateE:byte
extern _ZN10CStreaming10IsVeryBusyEv:near
extern _ZN10CStreaming21ms_numModelsRequestedE:byte
extern _ZN14CAEAudioEntity20m_pAudioEventVolumesE:byte
extern _ZN15CAEAudioUtility18ResolveProbabilityEf:near
extern _ZN15CAEAudioUtility19FindVehicleOfPlayerEv:near
extern _ZN21CAEVehicleAudioEntity25s_pPlayerAttachedForRadioE:byte
extern _ZN23CAEPedSpeechAudioEntity17LoadAndPlaySpeechEj:near
extern _ZN23CAEPedSpeechAudioEntity18GetSoundAndBankIDsEsPs:near
extern _ZN23CAEPedSpeechAudioEntity19IsGlobalContextPainEs:near
extern _ZN23CAEPedSpeechAudioEntity20s_bAllSpeechDisabledE:byte
extern _ZN23CAEPedSpeechAudioEntity27s_bPedConversationHappeningE:byte
extern _ZN23CAEPedSpeechAudioEntity28CanWePlayGlobalSpeechContextEs:near
extern _ZN23CAEPedSpeechAudioEntity28GetSpeechContextVolumeOffsetEs:near
extern _ZN23CAEPedSpeechAudioEntity30s_bPlayerConversationHappeningE:byte
extern _ZN23CAEPedSpeechAudioEntity36IsGlobalContextImportantForStreamingEs:near
extern _ZN23CAEPedSpeechAudioEntity37IsGlobalContextImportantForWidescreenEs:near
extern _ZN6CTimer14m_FrameCounterE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN8CWeather14UnderWaternessE:byte
extern _ZNK4CPed7IsAliveEv:near
extern sub_4e3fb0:near
extern sub_4e4600:near
extern sub_4e5f10:near
extern tempTimeOffset:byte
extern unk_858b8c:byte
extern unk_859600:byte
extern unk_8c80e8:byte
extern unk_b613e5:byte
extern unk_b61c4c:byte
extern unk_b6f02c:byte
extern unk_b6f03c:byte
extern unk_b6f065:byte
public _ZN23CAEPedSpeechAudioEntity11AddSayEventEisjfhhh
public loc_4e6582
public loc_4e658d
public loc_4e65ad
public loc_4e65d7
public loc_4e65e5
public loc_4e6603
public loc_4e6635
public loc_4e6665
public loc_4e6696
public loc_4e669d
public loc_4e66a4
public loc_4e66b4
public loc_4e66d9
public loc_4e66e7
public loc_4e66f9
public loc_4e672b
public loc_4e673c
public loc_4e674d
public loc_4e675c
public loc_4e675f
public loc_4e67c0
public loc_4e67da
public loc_4e685c
public loc_4e687b
public loc_4e6896
.text segment byte public use32 'CODE'
_ZN23CAEPedSpeechAudioEntity11AddSayEventEisjfhhh:
mov eax, dword ptr ds:[tempTimeOffset]
sub esp, 018h
push esi
mov esi, ecx
mov ecx, dword ptr [esp + 028h]
add ecx, eax
mov al, byte ptr [esi + 090h]
test al, al
mov dword ptr [esp + 028h], ecx
je short loc_4e6582
mov al, byte ptr ds:[_ZN23CAEPedSpeechAudioEntity20s_bAllSpeechDisabledE]
test al, al
jne short loc_4e6582
mov al, byte ptr [esi + 09Ah]
test al, al
je short loc_4e658d
loc_4e6582:
mov ax, 0FFFFh
pop esi
add esp, 018h
ret 01Ch
loc_4e658d:
mov al, byte ptr ds:[unk_b6f065]
test al, al
push ebx
push ebp
push edi
mov edi, dword ptr [esp + 030h]
je short loc_4e65ad
push edi
mov ecx, esi
call near ptr _ZN23CAEPedSpeechAudioEntity37IsGlobalContextImportantForWidescreenEs
test al, al
je near ptr loc_4e66d9
loc_4e65ad:
cmp byte ptr ds:[_ZN10CGameLogic9GameStateE], 2
je short loc_4e65d7
cmp di, 02Dh
jne short loc_4e65e5
test byte ptr ds:[_ZN6CTimer14m_FrameCounterE], 03Fh
jne short loc_4e65d7
mov al, byte ptr ds:[_ZN23CAEPedSpeechAudioEntity27s_bPedConversationHappeningE]
test al, al
jne short loc_4e65d7
mov al, byte ptr ds:[_ZN23CAEPedSpeechAudioEntity30s_bPlayerConversationHappeningE]
test al, al
je short loc_4e6603
loc_4e65d7:
pop edi
pop ebp
pop ebx
mov ax, 0FFFFh
pop esi
add esp, 018h
ret 01Ch
loc_4e65e5:
cmp di, 0165h
jne short loc_4e6603
fld dword ptr ds:[_ZN8CWeather14UnderWaternessE]
fcomp dword ptr ds:[unk_858b8c]
fnstsw ax
test ah, 5
jnp near ptr loc_4e66d9
loc_4e6603:
mov ecx, dword ptr [esp + 038h]
push ecx
call near ptr _ZN15CAEAudioUtility18ResolveProbabilityEf
add esp, 4
test al, al
je near ptr loc_4e66d9
cmp dword ptr [esp + 02Ch], 034h
jne near ptr loc_4e66d9
mov al, byte ptr [esi + 099h]
test al, al
je short loc_4e6635
mov al, byte ptr [esp + 03Ch]
test al, al
je short loc_4e65d7
loc_4e6635:
push edi
mov ecx, esi
call near ptr _ZN23CAEPedSpeechAudioEntity19IsGlobalContextPainEs
mov bl, al
test bl, bl
jne short loc_4e6665
push edi
call near ptr sub_4e4600
test al, al
jne short loc_4e6665
mov al, byte ptr [esi + 098h]
test al, al
je short loc_4e66a4
pop edi
pop ebp
pop ebx
mov ax, 0FFFFh
pop esi
add esp, 018h
ret 01Ch
loc_4e6665:
mov al, byte ptr [esi + 098h]
test al, al
je short loc_4e66a4
movsx edx, word ptr [esi + 0A8h]
imul edx, edx, 01Ch
movsx edx, word ptr [edx + unk_b61c4c]
push edx
mov ecx, esi
call near ptr _ZN23CAEPedSpeechAudioEntity19IsGlobalContextPainEs
test al, al
jne short loc_4e6696
push edx
call near ptr sub_4e4600
test al, al
je short loc_4e669d
loc_4e6696:
cmp dx, 0166h
jne short loc_4e66d9
loc_4e669d:
mov ecx, esi
call near ptr sub_4e3fb0
loc_4e66a4:
mov ecx, dword ptr [esi + 4]
call near ptr _ZNK4CPed7IsAliveEv
test al, al
jne short loc_4e66b4
test bl, bl
je short loc_4e66d9
loc_4e66b4:
push edi
mov ecx, esi
call near ptr _ZN23CAEPedSpeechAudioEntity36IsGlobalContextImportantForStreamingEs
test al, al
jne short loc_4e66e7
mov al, byte ptr [esp + 040h]
test al, al
jne short loc_4e66e7
mov al, byte ptr [esp + 044h]
test al, al
jne short loc_4e66e7
call near ptr _ZN10CStreaming10IsVeryBusyEv
test al, al
je short loc_4e66f9
loc_4e66d9:
pop edi
pop ebp
pop ebx
db 066h,0Dh,0FFh,0FFh ; or ax, 0xffff
pop esi
add esp, 018h
ret 01Ch
loc_4e66e7:
cmp dword ptr ds:[_ZN10CStreaming21ms_numModelsRequestedE], 0Fh
jle short loc_4e66f9
mov eax, dword ptr ds:[_ZN21CAEVehicleAudioEntity25s_pPlayerAttachedForRadioE]
test eax, eax
jne short loc_4e66d9
loc_4e66f9:
mov ebx, 2
cmp word ptr [esi + 092h], bx
jne short loc_4e673c
mov al, byte ptr ds:[unk_b613e5]
test al, al
je short loc_4e672b
mov al, byte ptr [esi + 098h]
test al, al
jne short loc_4e672b
push 0
call near ptr _Z13FindPlayerPedi
mov ecx, dword ptr [esi + 4]
add esp, 4
cmp ecx, eax
je short loc_4e66d9
loc_4e672b:
push 0
call near ptr _Z13FindPlayerPedi
mov ecx, dword ptr [esi + 4]
add esp, 4
cmp ecx, eax
jne short loc_4e66d9
loc_4e673c:
mov eax, dword ptr ds:[unk_b6f03c]
test eax, eax
lea edx, [eax + 030h]
jne short loc_4e674d
mov edx, offset unk_b6f02c
loc_4e674d:
mov eax, dword ptr [esi + 4]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_4e675c
lea eax, [ecx + 030h]
jmp short loc_4e675f
loc_4e675c:
add eax, 4
loc_4e675f:
push edx
push eax
lea eax, [esp + 024h]
push eax
call near ptr CVector__Sub
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 01Ch], ecx
add esp, 0Ch
lea ecx, [esp + 010h]
mov dword ptr [esp + 014h], edx
mov dword ptr [esp + 018h], eax
call near ptr CVector__MagnitudeSqr
fcomp dword ptr ds:[unk_859600]
fnstsw ax
test ah, 041h
je near ptr loc_4e66d9
cmp word ptr [esi + 092h], bx
mov ecx, esi
push edi
jne short loc_4e67c0
call near ptr _ZN23CAEPedSpeechAudioEntity28CanWePlayGlobalSpeechContextEs
cmp dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE], eax
jb near ptr loc_4e66d9
mov ebp, 5
jmp short loc_4e67da
loc_4e67c0:
call near ptr sub_4e5f10
mov ebp, eax
test bp, bp
jl near ptr loc_4e66d9
cmp bp, 5
jge near ptr loc_4e66d9
loc_4e67da:
lea ecx, [esp + 03Ch]
push ecx
push edi
mov ecx, esi
call near ptr _ZN23CAEPedSpeechAudioEntity18GetSoundAndBankIDsEsPs
mov ebx, eax
test bx, bx
jl near ptr loc_4e66d9
push edi
mov ecx, esi
call near ptr CPedSound__SetDelayForNextAudio
mov edx, dword ptr ds:[_ZN14CAEAudioEntity20m_pAudioEventVolumesE]
movsx eax, byte ptr [edx + 034h]
mov cl, byte ptr [esp + 044h]
mov dl, byte ptr [esp + 040h]
mov dword ptr [esp + 03Ch], eax
mov eax, dword ptr [esi + 4]
fild dword ptr [esp + 03Ch]
mov byte ptr [esi + 09Bh], cl
mov byte ptr [esi + 09Ch], dl
fstp dword ptr [esi + 0ACh]
mov ecx, dword ptr [eax + 058Ch]
test ecx, ecx
je short loc_4e685c
mov ecx, dword ptr [eax + 046Ch]
test ch, 1
je short loc_4e685c
call near ptr _ZN15CAEAudioUtility19FindVehicleOfPlayerEv
mov ecx, dword ptr [esi + 4]
cmp dword ptr [ecx + 058Ch], eax
jne short loc_4e685c
cmp di, 0151h
je short loc_4e685c
mov byte ptr [esi + 09Bh], 1
loc_4e685c:
mov ax, word ptr [esi + 092h]
db 066h,03Dh,02h,00h ; cmp ax, 2
jne short loc_4e687b
fld dword ptr ds:[unk_8c80e8]
fadd dword ptr [esi + 0ACh]
fstp dword ptr [esi + 0ACh]
loc_4e687b:
db 066h,03Dh,02h,00h ; cmp ax, 2
mov word ptr [esi + 0A8h], bp
mov byte ptr [esi + 098h], 1
jne short loc_4e6896
mov byte ptr ds:[unk_b613e5], 1
loc_4e6896:
push edi
mov ecx, esi
mov word ptr [esi + 0B0h], di
call near ptr _ZN23CAEPedSpeechAudioEntity28GetSpeechContextVolumeOffsetEs
fadd dword ptr [esi + 0ACh]
mov edx, dword ptr [esp + 034h]
push edx
mov ecx, esi
fstp dword ptr [esi + 0ACh]
call near ptr _ZN23CAEPedSpeechAudioEntity17LoadAndPlaySpeechEj
pop edi
pop ebp
mov ax, bx
pop ebx
pop esi
add esp, 018h
ret 01Ch
db 090h,090h,090h,090h,090h,090h
.text ends
end
