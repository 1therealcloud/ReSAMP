.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AudioEngine:byte
extern _ZN12CAudioEngine9StopRadioEP21tVehicleAudioSettingsh:near
extern _ZN21CAEVehicleAudioEntity13PlaySkidSoundEsff:near
extern _ZN21CAEVehicleAudioEntity15s_pPlayerDriverE:byte
extern _ZN21CAEVehicleAudioEntity19PlayTrainBrakeSoundEsff:near
extern _ZN21CAEVehicleAudioEntity25s_pPlayerAttachedForRadioE:byte
extern _ZN21CAEVehicleAudioEntity31s_pVehicleAudioSettingsForRadioE:byte
extern _ZN8CAESound18StopSoundAndForgetEv:near
extern _ZN8CAESound24SetIndividualEnvironmentEtt:near
extern _ZN8CAESound9StopSoundEv:near
extern unk_b6b9a0:byte
extern unk_b6b9a2:byte
public _ZN21CAEVehicleAudioEntity9TerminateEv
public loc_4fb8e1
public loc_4fb8f8
public loc_4fb94f
public loc_4fb979
public loc_4fb9a3
public loc_4fb9cd
public loc_4fb9e2
public loc_4fb9f7
public loc_4fba0c
public loc_4fba31
public loc_4fba39
public loc_4fba43
public loc_4fbaa0
public loc_4fbaa8
public loc_4fbaaf
public loc_4fbade
public loc_4fbaec
public loc_4fbaf8
public loc_4fbb04
.text segment byte public use32 'CODE'
_ZN21CAEVehicleAudioEntity9TerminateEv:
push ebx
push esi
mov esi, ecx
mov al, byte ptr [esi + 0A4h]
xor ebx, ebx
db 03Ah,0C3h ; cmp al, bl
je near ptr loc_4fbb04
push ebp
push edi
lea edi, [esi + 0E8h]
mov ebp, 0Ch
loc_4fb8e1:
mov ecx, dword ptr [edi]
cmp ecx, ebx
je short loc_4fb8f8
push ebx
push 4
call near ptr _ZN8CAESound24SetIndividualEnvironmentEtt
mov ecx, dword ptr [edi]
call near ptr _ZN8CAESound9StopSoundEv
mov dword ptr [edi], ebx
loc_4fb8f8:
add edi, 8
dec ebp
jne short loc_4fb8e1
push 0C2C80000h
push 03F800000h
or edi, 0FFFFFFFFh
push edi
mov ecx, esi
call near ptr _ZN21CAEVehicleAudioEntity13PlaySkidSoundEsff
push 0C2C80000h
push 03F800000h
push edi
mov ecx, esi
call near ptr _ZN21CAEVehicleAudioEntity19PlayTrainBrakeSoundEsff
mov ecx, dword ptr [esi + 0158h]
cmp ecx, ebx
je short loc_4fb94f
push ebx
push 4
call near ptr _ZN8CAESound24SetIndividualEnvironmentEtt
mov ecx, dword ptr [esi + 0158h]
call near ptr _ZN8CAESound9StopSoundEv
mov dword ptr [esi + 0158h], ebx
mov word ptr [esi + 0156h], di
loc_4fb94f:
mov ecx, dword ptr [esi + 0160h]
cmp ecx, ebx
je short loc_4fb979
push ebx
push 4
call near ptr _ZN8CAESound24SetIndividualEnvironmentEtt
mov ecx, dword ptr [esi + 0160h]
call near ptr _ZN8CAESound9StopSoundEv
mov dword ptr [esi + 0160h], ebx
mov word ptr [esi + 015Ch], di
loc_4fb979:
mov ecx, dword ptr [esi + 0168h]
cmp ecx, ebx
je short loc_4fb9a3
push ebx
push 4
call near ptr _ZN8CAESound24SetIndividualEnvironmentEtt
mov ecx, dword ptr [esi + 0168h]
call near ptr _ZN8CAESound9StopSoundEv
mov dword ptr [esi + 0168h], ebx
mov word ptr [esi + 0164h], di
loc_4fb9a3:
mov ecx, dword ptr [esi + 0170h]
cmp ecx, ebx
je short loc_4fb9cd
push ebx
push 4
call near ptr _ZN8CAESound24SetIndividualEnvironmentEtt
mov ecx, dword ptr [esi + 0170h]
call near ptr _ZN8CAESound9StopSoundEv
mov dword ptr [esi + 0170h], ebx
mov word ptr [esi + 016Ch], di
loc_4fb9cd:
mov ecx, dword ptr [esi + 0178h]
cmp ecx, ebx
je short loc_4fb9e2
call near ptr _ZN8CAESound18StopSoundAndForgetEv
mov dword ptr [esi + 0178h], ebx
loc_4fb9e2:
mov ecx, dword ptr [esi + 017Ch]
cmp ecx, ebx
je short loc_4fb9f7
call near ptr _ZN8CAESound18StopSoundAndForgetEv
mov dword ptr [esi + 017Ch], ebx
loc_4fb9f7:
mov ecx, dword ptr [esi + 0180h]
cmp ecx, ebx
je short loc_4fba0c
call near ptr _ZN8CAESound18StopSoundAndForgetEv
mov dword ptr [esi + 0180h], ebx
loc_4fba0c:
cmp byte ptr [esi + 0A5h], bl
je short loc_4fba43
movsx eax, byte ptr [esi + 09Bh]
sub eax, ebx
je short loc_4fba31
sub eax, 2
je short loc_4fba31
dec eax
jne short loc_4fba43
push ebx
lea eax, [esi + 080h]
push eax
jmp short loc_4fba39
loc_4fba31:
push ebx
lea ecx, [esi + 080h]
push ecx
loc_4fba39:
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine9StopRadioEP21tVehicleAudioSettingsh
loc_4fba43:
xor eax, eax
mov ax, word ptr [esi + 0E0h]
cmp ax, di
je short loc_4fbaaf
add eax, -7
cmp ax, bx
jl short loc_4fbaa8
db 066h,03Dh,0Ah,00h ; cmp ax, 0xa
jge short loc_4fbaa8
movsx edx, ax
mov cx, word ptr [edx*4 + unk_b6b9a0]
cmp cx, word ptr [esi + 0DCh]
sete cl
db 03Ah,0CBh ; cmp cl, bl
je short loc_4fbaa8
cmp ax, bx
jl short loc_4fbaa8
db 066h,03Dh,0Ah,00h ; cmp ax, 0xa
jge short loc_4fbaa8
movsx eax, ax
xor ecx, ecx
mov cx, word ptr [eax*4 + unk_b6b9a2]
cmp cx, bx
jle short loc_4fbaa0
dec ecx
mov word ptr [eax*4 + unk_b6b9a2], cx
jmp short loc_4fbaa8
loc_4fbaa0:
mov word ptr [eax*4 + unk_b6b9a2], bx
loc_4fbaa8:
mov word ptr [esi + 0E0h], di
loc_4fbaaf:
cmp byte ptr [esi + 0A5h], bl
mov word ptr [esi + 0DCh], di
mov word ptr [esi + 0DEh], di
pop edi
mov dword ptr [esi + 4], ebx
mov byte ptr [esi + 0A9h], bl
pop ebp
je short loc_4fbade
mov byte ptr [esi + 0A5h], bl
mov dword ptr ds:[_ZN21CAEVehicleAudioEntity15s_pPlayerDriverE], ebx
jmp short loc_4fbaec
loc_4fbade:
cmp byte ptr [esi + 0A6h], bl
je short loc_4fbaf8
mov byte ptr [esi + 0A6h], bl
loc_4fbaec:
mov dword ptr ds:[_ZN21CAEVehicleAudioEntity25s_pPlayerAttachedForRadioE], ebx
mov dword ptr ds:[_ZN21CAEVehicleAudioEntity31s_pVehicleAudioSettingsForRadioE], ebx
loc_4fbaf8:
mov byte ptr [esi + 0A7h], bl
mov byte ptr [esi + 0A4h], bl
loc_4fbb04:
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
