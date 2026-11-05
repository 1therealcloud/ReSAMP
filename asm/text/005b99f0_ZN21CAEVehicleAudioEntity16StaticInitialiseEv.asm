.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AEAudioHardware:byte
extern _ZN16CAEAudioHardware13LoadSoundBankEts:near
extern _ZN21CAEVehicleAudioEntity15s_pPlayerDriverE:byte
extern _ZN21CAEVehicleAudioEntity21s_HelicoptorsDisabledE:byte
extern _ZN21CAEVehicleAudioEntity25s_pPlayerAttachedForRadioE:byte
extern _ZN21CAEVehicleAudioEntity31s_pVehicleAudioSettingsForRadioE:byte
extern unk_b6b998:byte
extern unk_b6b9a2:byte
public _ZN21CAEVehicleAudioEntity16StaticInitialiseEv
public loc_5b9a00
.text segment byte public use32 'CODE'
_ZN21CAEVehicleAudioEntity16StaticInitialiseEv:
push ebx
or edx, 0FFFFFFFFh
mov eax, offset unk_b6b9a2
mov ecx, 0Ah
xor ebx, ebx
loc_5b9a00:
mov word ptr [eax - 2], dx
mov word ptr [eax], bx
add eax, 4
dec ecx
jne short loc_5b9a00
push 013h
push 08Ah
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware13LoadSoundBankEts
push 012h
push 0Dh
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware13LoadSoundBankEts
push 011h
push 04Ah
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware13LoadSoundBankEts
mov dword ptr ds:[_ZN21CAEVehicleAudioEntity31s_pVehicleAudioSettingsForRadioE], ebx
mov dword ptr ds:[_ZN21CAEVehicleAudioEntity25s_pPlayerAttachedForRadioE], ebx
mov dword ptr ds:[_ZN21CAEVehicleAudioEntity15s_pPlayerDriverE], ebx
mov word ptr ds:[unk_b6b998], bx
mov byte ptr ds:[_ZN21CAEVehicleAudioEntity21s_HelicoptorsDisabledE], bl
pop ebx
ret
db 090h,090h,090h,090h,090h
.text ends
end
