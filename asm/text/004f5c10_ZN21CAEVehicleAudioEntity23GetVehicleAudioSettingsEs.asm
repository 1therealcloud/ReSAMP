.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _VehicleAudioProperties:byte
public _ZN21CAEVehicleAudioEntity23GetVehicleAudioSettingsEs
.text segment byte public use32 'CODE'
_ZN21CAEVehicleAudioEntity23GetVehicleAudioSettingsEs:
movsx eax, word ptr [esp + 8]
push esi
sub eax, 0190h
push edi
lea esi, [eax + eax*8]
mov eax, dword ptr [esp + 0Ch]
lea esi, [esi*4 + _VehicleAudioProperties]
mov ecx, 9
mov edi, eax
rep movsd
pop edi
pop esi
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
