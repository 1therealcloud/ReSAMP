.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AudioEngine:byte
extern _ZN12CAudioEngine9StopRadioEP21tVehicleAudioSettingsh:near
extern _ZN21CAEVehicleAudioEntity13PlaySkidSoundEsff:near
extern _ZN21CAEVehicleAudioEntity24CancelVehicleEngineSoundEs:near
extern _ZN21CAEVehicleAudioEntity25s_pPlayerAttachedForRadioE:byte
extern _ZN21CAEVehicleAudioEntity31s_pVehicleAudioSettingsForRadioE:byte
extern _ZN8CAESound24SetIndividualEnvironmentEtt:near
extern _ZN8CAESound9StopSoundEv:near
public _ZN21CAEVehicleAudioEntity18JustWreckedVehicleEv
public loc_4fd0dd
public loc_4fd0e5
public loc_4fd0ef
public loc_4fd0fb
public loc_4fd116
public loc_4fd118
public loc_4fd129
public loc_4fd130
public loc_4fd13f
public loc_4fd17e
public loc_4fd1a8
public loc_4fd1d2
public loc_4fd1fc
public loc_4fd220
public loc_4fd243
public loc_4fd266
public loc_4fd26c
public loc_4fd278
.text segment byte public use32 'CODE'
_ZN21CAEVehicleAudioEntity18JustWreckedVehicleEv:
push ebx
push esi
mov esi, ecx
mov al, byte ptr [esi + 0A5h]
xor ebx, ebx
db 03Ah,0C3h ; cmp al, bl
je short loc_4fd0fb
movsx eax, byte ptr [esi + 09Bh]
sub eax, ebx
je short loc_4fd0dd
sub eax, 2
je short loc_4fd0dd
dec eax
jne short loc_4fd0ef
push ebx
lea eax, [esi + 080h]
push eax
jmp short loc_4fd0e5
loc_4fd0dd:
push ebx
lea ecx, [esi + 080h]
push ecx
loc_4fd0e5:
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine9StopRadioEP21tVehicleAudioSettingsh
loc_4fd0ef:
mov dword ptr ds:[_ZN21CAEVehicleAudioEntity25s_pPlayerAttachedForRadioE], ebx
mov dword ptr ds:[_ZN21CAEVehicleAudioEntity31s_pVehicleAudioSettingsForRadioE], ebx
loc_4fd0fb:
movsx eax, byte ptr [esi + 080h]
cmp eax, 9
push edi
db 077h,037h ; ja 0x4fd13f
db 0Fh,0B6h,090h ; movzx edx, byte ptr [eax + 0x4fd278]
dd offset loc_4fd278
db 0FFh,024h,095h ; jmp dword ptr [edx*4 + 0x4fd26c]
dd offset loc_4fd26c
loc_4fd116:
xor edi, edi
loc_4fd118:
push edi
mov ecx, esi
call near ptr _ZN21CAEVehicleAudioEntity24CancelVehicleEngineSoundEs
inc edi
cmp di, 0Ch
jl short loc_4fd118
jmp short loc_4fd13f
loc_4fd129:
xor edi, edi
jmp short loc_4fd130
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_4fd130:
push edi
mov ecx, esi
call near ptr _ZN21CAEVehicleAudioEntity24CancelVehicleEngineSoundEs
inc edi
cmp di, 0Ch
jl short loc_4fd130
loc_4fd13f:
push 0C2C80000h
push 03F800000h
or edi, 0FFFFFFFFh
push edi
mov ecx, esi
call near ptr _ZN21CAEVehicleAudioEntity13PlaySkidSoundEsff
mov ecx, dword ptr [esi + 0158h]
cmp ecx, ebx
je short loc_4fd17e
push ebx
push 4
call near ptr _ZN8CAESound24SetIndividualEnvironmentEtt
mov ecx, dword ptr [esi + 0158h]
call near ptr _ZN8CAESound9StopSoundEv
mov dword ptr [esi + 0158h], ebx
mov word ptr [esi + 0156h], di
loc_4fd17e:
mov ecx, dword ptr [esi + 0160h]
cmp ecx, ebx
je short loc_4fd1a8
push ebx
push 4
call near ptr _ZN8CAESound24SetIndividualEnvironmentEtt
mov ecx, dword ptr [esi + 0160h]
call near ptr _ZN8CAESound9StopSoundEv
mov dword ptr [esi + 0160h], ebx
mov word ptr [esi + 015Ch], di
loc_4fd1a8:
mov ecx, dword ptr [esi + 0168h]
cmp ecx, ebx
je short loc_4fd1d2
push ebx
push 4
call near ptr _ZN8CAESound24SetIndividualEnvironmentEtt
mov ecx, dword ptr [esi + 0168h]
call near ptr _ZN8CAESound9StopSoundEv
mov dword ptr [esi + 0168h], ebx
mov word ptr [esi + 0164h], di
loc_4fd1d2:
mov ecx, dword ptr [esi + 0170h]
cmp ecx, ebx
je short loc_4fd1fc
push ebx
push 4
call near ptr _ZN8CAESound24SetIndividualEnvironmentEtt
mov ecx, dword ptr [esi + 0170h]
call near ptr _ZN8CAESound9StopSoundEv
mov dword ptr [esi + 0170h], ebx
mov word ptr [esi + 016Ch], di
loc_4fd1fc:
mov ecx, dword ptr [esi + 0178h]
cmp ecx, ebx
pop edi
je short loc_4fd220
push ebx
push 4
call near ptr _ZN8CAESound24SetIndividualEnvironmentEtt
mov ecx, dword ptr [esi + 0178h]
call near ptr _ZN8CAESound9StopSoundEv
mov dword ptr [esi + 0178h], ebx
loc_4fd220:
mov ecx, dword ptr [esi + 017Ch]
cmp ecx, ebx
je short loc_4fd243
push ebx
push 4
call near ptr _ZN8CAESound24SetIndividualEnvironmentEtt
mov ecx, dword ptr [esi + 017Ch]
call near ptr _ZN8CAESound9StopSoundEv
mov dword ptr [esi + 017Ch], ebx
loc_4fd243:
mov ecx, dword ptr [esi + 0180h]
cmp ecx, ebx
je short loc_4fd266
push ebx
push 4
call near ptr _ZN8CAESound24SetIndividualEnvironmentEtt
mov ecx, dword ptr [esi + 0180h]
call near ptr _ZN8CAESound9StopSoundEv
mov dword ptr [esi + 0180h], ebx
loc_4fd266:
pop esi
pop ebx
ret
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_4fd26c:
dd offset loc_4fd116
dd offset loc_4fd129
dd offset loc_4fd13f
loc_4fd278:
db 00h,00h,00h,01h,01h,01h,01h,02h,01h,01h,090h,090h,090h,090h,090h,090h
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
