.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AudioEngine:byte
extern _CGamma__setGamma:near
extern _ZN12CAudioEngine19SetBassEnhanceOnOffEh:near
extern _ZN12CAudioEngine20SetMusicMasterVolumeEa:near
extern _ZN12CAudioEngine22SetEffectsMasterVolumeEa:near
extern _ZN12CAudioEngine23SetRadioAutoRetuneOnOffEh:near
extern _ZN4Fx_c12SetFxQualityE11FxQuality_e:near
extern _ZN7CCamera20m_bUseMouse3rdPersonE:byte
extern _ZN7CCamera20m_fMouseAccelHorzntlE:byte
extern _ZN8CVehicle20m_bEnableMouseFlyingE:byte
extern _ZN8CVehicle22m_bEnableMouseSteeringE:byte
extern _ZN9CRenderer15ms_lodDistScaleE:byte
extern _mouseInvertY:byte
extern g_fx:byte
extern gamma:byte
extern unk_ba6795:byte
extern unk_ba6797:byte
extern unk_ba6798:byte
extern unk_ba6799:byte
public _ZN12CMenuManager21SetDefaultPreferencesEa
public loc_573b03
public loc_573b77
public loc_573bf8
public loc_573c49
public loc_573c4a
public loc_573c50
public loc_573c60
.text segment byte public use32 'CODE'
_ZN12CMenuManager21SetDefaultPreferencesEa:
movsx eax, byte ptr [esp + 4]
add eax, -3
cmp eax, 021h
push esi
mov esi, ecx
db 0Fh,087h,056h,01h,00h,00h ; ja 0x573c4a
db 0Fh,0B6h,080h ; movzx eax, byte ptr [eax + 0x573c60]
dd offset loc_573c60
push ebx
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x573c50]
dd offset loc_573c50
loc_573b03:
mov al, 040h
mov byte ptr [esi + 04Fh], al
mov byte ptr [esi + 050h], al
mov ebx, 1
xor eax, eax
xor ecx, ecx
mov byte ptr [esi + 04Eh], bl
mov byte ptr [esi + 051h], bl
mov byte ptr [esi + 04Dh], bl
mov byte ptr [esi + 0C5h], al
mov byte ptr [esi + 0B0h], al
mov cl, byte ptr ds:[unk_ba6798]
push ecx
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine20SetMusicMasterVolumeEa
xor edx, edx
mov dl, byte ptr ds:[unk_ba6797]
mov ecx, offset AudioEngine
push edx
call near ptr _ZN12CAudioEngine22SetEffectsMasterVolumeEa
xor eax, eax
mov al, byte ptr ds:[unk_ba6799]
mov ecx, offset AudioEngine
push eax
call near ptr _ZN12CAudioEngine19SetBassEnhanceOnOffEh
pop ebx
xor ecx, ecx
mov cl, byte ptr ds:[unk_ba6795]
pop esi
mov dword ptr [esp + 4], ecx
mov ecx, offset AudioEngine
jmp near ptr _ZN12CAudioEngine23SetRadioAutoRetuneOnOffEh
loc_573b77:
push 2
mov ecx, offset g_fx
call near ptr _ZN4Fx_c12SetFxQualityE11FxQuality_e
mov ebx, 1
push ebx
push 03F000000h
mov ecx, offset gamma
mov dword ptr [esi + 03Ch], 0100h
call near ptr _CGamma__setGamma
mov dword ptr [esi + 040h], 03F99999Ah
mov dword ptr ds:[_ZN9CRenderer15ms_lodDistScaleE], 03F99999Ah
mov edx, dword ptr [esi + 0D4h]
xor eax, eax
mov byte ptr [esi + 04Ch], bl
mov byte ptr [esi + 021h], bl
mov byte ptr [esi + 0E8h], bl
mov byte ptr [esi + 0C4h], bl
mov dword ptr [esi + 0C8h], ebx
mov dword ptr [esi + 0CCh], ebx
mov byte ptr [esi + 04Bh], al
mov byte ptr [esi + 04Ah], al
mov dword ptr [esi + 024h], eax
mov dword ptr [esi + 0D8h], edx
mov ecx, 01010101h
mov dword ptr [esi + 045h], ecx
mov byte ptr [esi + 049h], cl
pop ebx
mov byte ptr [esi + 044h], al
pop esi
ret 4
loc_573bf8:
xor eax, eax
mov byte ptr [esi + 0D0h], al
mov byte ptr ds:[_mouseInvertY], al
mov byte ptr ds:[_ZN8CVehicle22m_bEnableMouseSteeringE], al
mov dword ptr ds:[_ZN7CCamera20m_fMouseAccelHorzntlE], 03B23D70Ah
mov ebx, 1
mov byte ptr ds:[_ZN7CCamera20m_bUseMouse3rdPersonE], bl
mov byte ptr ds:[_ZN8CVehicle20m_bEnableMouseFlyingE], bl
mov byte ptr [esi + 0B1h], al
mov byte ptr [esi + 0B2h], al
mov byte ptr [esi + 0B3h], al
mov byte ptr [esi + 0B4h], al
mov byte ptr [esi + 0B5h], al
mov byte ptr [esi + 0B6h], al
loc_573c49:
pop ebx
loc_573c4a:
pop esi
ret 4
mov edi, edi
loc_573c50:
dd offset loc_573b03
dd offset loc_573b77
dd offset loc_573bf8
dd offset loc_573c49
loc_573c60:
db 00h,01h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h
db 03h,03h,03h,03h,03h,03h,03h,03h,01h,03h,03h,03h,03h,03h,03h,03h
db 03h,02h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
