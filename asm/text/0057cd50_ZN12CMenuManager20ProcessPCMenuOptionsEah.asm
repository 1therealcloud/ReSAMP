.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CSettings__SetCurrentVideoMode:near
extern ControlsManager:byte
extern GetVideoModeStringArray_:near
extern _RwD3D9ChangeMultiSamplingLevels:near
extern _RwD3D9EngineGetMaxMultiSamplingLevels:near
extern _Z22RwTextureSetMipmappingi:near
extern _ZN12CMenuManager12SaveSettingsEv:near
extern _ZN12CMenuManager17SwitchToNewScreenEa:near
extern _ZN12CMenuManager18CentreMousePointerEv:near
extern _ZN12CMenuManager21SetDefaultPreferencesEa:near
extern _ZN12CMenuManager33InitialiseChangedLanguageSettingsEb:near
extern _ZN12CPostEffects36DoScreenModeDependentInitializationsEv:near
extern _ZN24CControllerConfigManager14ReinitControlsEv:near
extern _ZN4Fx_c12GetFxQualityEv:near
extern _ZN4Fx_c12SetFxQualityE11FxQuality_e:near
extern _ZN7CCamera20m_bUseMouse3rdPersonE:byte
extern _ZN8CVehicle20m_bEnableMouseFlyingE:byte
extern _ZN8CVehicle22m_bEnableMouseSteeringE:byte
extern _mouseInvertY:byte
extern g_fx:byte
extern j__RwEngineGetNumVideoModes:near
extern unk_8ce012:byte
extern unk_8ce040:byte
public _ZN12CMenuManager20ProcessPCMenuOptionsEah
public loc_57cd8f
public loc_57cdad
public loc_57cdcd
public loc_57cded
public loc_57ce0d
public loc_57ce2d
public loc_57ce4d
public loc_57ce6d
public loc_57ce9a
public loc_57cec7
public loc_57cee1
public loc_57cf1b
public loc_57cf3b
public loc_57cf5b
public loc_57cf7f
public loc_57cf9b
public loc_57cfd0
public loc_57cfdf
public loc_57d003
public loc_57d020
public loc_57d030
public loc_57d03f
public loc_57d060
public loc_57d07d
public loc_57d0c6
public loc_57d0fb
public loc_57d109
public loc_57d136
public loc_57d149
public loc_57d185
public loc_57d1af
public loc_57d1d4
public loc_57d1f8
public loc_57d21f
public loc_57d23a
public loc_57d25d
public loc_57d268
public loc_57d29f
public loc_57d2ba
public loc_57d2fa
public loc_57d313
public loc_57d322
public loc_57d32b
public loc_57d331
public loc_57d34c
public loc_57d375
public loc_57d386
public loc_57d397
public loc_57d3a5
public loc_57d3cd
public loc_57d3dd
public loc_57d3ef
public loc_57d401
public loc_57d418
public loc_57d429
public loc_57d438
public loc_57d447
public loc_57d449
public loc_57d454
public loc_57d4dc
.text segment byte public use32 'CODE'
_ZN12CMenuManager20ProcessPCMenuOptionsEah:
push ebx
push esi
mov esi, ecx
movsx eax, byte ptr [esi + 015Dh]
mov ecx, dword ptr [esi + 054h]
imul eax, eax, 0E2h
lea edx, [ecx + ecx*8]
movzx edx, byte ptr [eax + edx*2 + unk_8ce012]
add edx, -6
cmp edx, 03Bh
push edi
mov ebx, 1
db 0Fh,087h,0C6h,06h,00h,00h ; ja 0x57d447
db 0Fh,0B6h,092h ; movzx edx, byte ptr [edx + 0x57d4dc]
dd offset loc_57d4dc
db 0FFh,024h,095h ; jmp dword ptr [edx*4 + 0x57d454]
dd offset loc_57d454
loc_57cd8f:
mov al, byte ptr ds:[_mouseInvertY]
test al, al
sete al
mov ecx, esi
mov byte ptr ds:[_mouseInvertY], al
call near ptr _ZN12CMenuManager12SaveSettingsEv
pop edi
pop esi
mov al, bl
pop ebx
ret 8
loc_57cdad:
mov al, byte ptr [esi + 0B1h]
test al, al
sete cl
mov byte ptr [esi + 0B1h], cl
mov ecx, esi
call near ptr _ZN12CMenuManager12SaveSettingsEv
pop edi
pop esi
mov al, bl
pop ebx
ret 8
loc_57cdcd:
mov al, byte ptr [esi + 0B2h]
test al, al
sete dl
mov ecx, esi
mov byte ptr [esi + 0B2h], dl
call near ptr _ZN12CMenuManager12SaveSettingsEv
pop edi
pop esi
mov al, bl
pop ebx
ret 8
loc_57cded:
mov al, byte ptr [esi + 0B3h]
test al, al
sete al
mov ecx, esi
mov byte ptr [esi + 0B3h], al
call near ptr _ZN12CMenuManager12SaveSettingsEv
pop edi
pop esi
mov al, bl
pop ebx
ret 8
loc_57ce0d:
mov al, byte ptr [esi + 0B4h]
test al, al
sete cl
mov byte ptr [esi + 0B4h], cl
mov ecx, esi
call near ptr _ZN12CMenuManager12SaveSettingsEv
pop edi
pop esi
mov al, bl
pop ebx
ret 8
loc_57ce2d:
mov al, byte ptr [esi + 0B5h]
test al, al
sete dl
mov ecx, esi
mov byte ptr [esi + 0B5h], dl
call near ptr _ZN12CMenuManager12SaveSettingsEv
pop edi
pop esi
mov al, bl
pop ebx
ret 8
loc_57ce4d:
mov al, byte ptr [esi + 0B6h]
test al, al
sete al
mov ecx, esi
mov byte ptr [esi + 0B6h], al
call near ptr _ZN12CMenuManager12SaveSettingsEv
pop edi
pop esi
mov al, bl
pop ebx
ret 8
loc_57ce6d:
mov al, byte ptr [esi + 0D0h]
test al, al
jne near ptr loc_57d449
mov al, byte ptr ds:[_ZN8CVehicle22m_bEnableMouseSteeringE]
test al, al
sete cl
mov byte ptr ds:[_ZN8CVehicle22m_bEnableMouseSteeringE], cl
mov ecx, esi
call near ptr _ZN12CMenuManager12SaveSettingsEv
pop edi
pop esi
mov al, bl
pop ebx
ret 8
loc_57ce9a:
mov al, byte ptr [esi + 0D0h]
test al, al
jne near ptr loc_57d449
mov al, byte ptr ds:[_ZN8CVehicle20m_bEnableMouseFlyingE]
test al, al
sete dl
mov ecx, esi
mov byte ptr ds:[_ZN8CVehicle20m_bEnableMouseFlyingE], dl
call near ptr _ZN12CMenuManager12SaveSettingsEv
pop edi
pop esi
mov al, bl
pop ebx
ret 8
loc_57cec7:
mov al, byte ptr [esi + 04Ch]
test al, al
sete al
mov ecx, esi
mov byte ptr [esi + 04Ch], al
call near ptr _ZN12CMenuManager12SaveSettingsEv
pop edi
pop esi
mov al, bl
pop ebx
ret 8
loc_57cee1:
mov al, byte ptr [esi + 0E9h]
test al, al
je near ptr loc_57d449
mov al, byte ptr [esi + 0C4h]
test al, al
sete al
movzx ecx, al
push ecx
mov byte ptr [esi + 0C4h], al
call near ptr _Z22RwTextureSetMipmappingi
add esp, 4
mov ecx, esi
call near ptr _ZN12CMenuManager12SaveSettingsEv
pop edi
pop esi
mov al, bl
pop ebx
ret 8
loc_57cf1b:
mov al, byte ptr [esi + 0C5h]
test al, al
sete dl
mov ecx, esi
mov byte ptr [esi + 0C5h], dl
call near ptr _ZN12CMenuManager12SaveSettingsEv
pop edi
pop esi
mov al, bl
pop ebx
ret 8
loc_57cf3b:
mov al, byte ptr [esi + 0E8h]
test al, al
sete al
mov ecx, esi
mov byte ptr [esi + 0E8h], al
call near ptr _ZN12CMenuManager12SaveSettingsEv
pop edi
pop esi
mov al, bl
pop ebx
ret 8
loc_57cf5b:
cmp byte ptr [esi + 0D0h], bl
jne short loc_57cf7f
mov byte ptr [esi + 0D0h], 0
mov ecx, esi
mov byte ptr ds:[_ZN7CCamera20m_bUseMouse3rdPersonE], bl
call near ptr _ZN12CMenuManager12SaveSettingsEv
pop edi
pop esi
mov al, bl
pop ebx
ret 8
loc_57cf7f:
mov byte ptr [esi + 0D0h], bl
mov ecx, esi
mov byte ptr ds:[_ZN7CCamera20m_bUseMouse3rdPersonE], 0
call near ptr _ZN12CMenuManager12SaveSettingsEv
pop edi
pop esi
mov al, bl
pop ebx
ret 8
loc_57cf9b:
mov al, byte ptr [esp + 014h]
test al, al
jne near ptr loc_57d07d
call near ptr GetVideoModeStringArray_
mov edx, dword ptr [esi + 0D8h]
mov edi, eax
mov al, byte ptr [esp + 010h]
test al, al
jle short loc_57d020
inc edx
mov eax, edx
mov dword ptr [esi + 0D8h], edx
cmp dword ptr [edi + eax*4], 0
jne short loc_57cfdf
jmp short loc_57cfd0
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_57cfd0:
inc eax
mov ecx, eax
mov dword ptr [esi + 0D8h], eax
cmp dword ptr [edi + ecx*4], 0
je short loc_57cfd0
loc_57cfdf:
call near ptr j__RwEngineGetNumVideoModes
cmp dword ptr [esi + 0D8h], eax
jl near ptr loc_57d449
mov dword ptr [esi + 0D8h], 0
cmp dword ptr [edi], 0
jne near ptr loc_57d449
loc_57d003:
mov ecx, dword ptr [esi + 0D8h]
inc ecx
mov edx, ecx
mov dword ptr [esi + 0D8h], ecx
cmp dword ptr [edi + edx*4], 0
je short loc_57d003
pop edi
pop esi
mov al, bl
pop ebx
ret 8
loc_57d020:
dec edx
mov eax, edx
mov dword ptr [esi + 0D8h], edx
cmp dword ptr [edi + eax*4], 0
jne short loc_57d03f
nop
loc_57d030:
dec eax
mov ecx, eax
mov dword ptr [esi + 0D8h], eax
cmp dword ptr [edi + ecx*4], 0
je short loc_57d030
loc_57d03f:
test eax, eax
jge near ptr loc_57d449
call near ptr j__RwEngineGetNumVideoModes
dec eax
mov dword ptr [esi + 0D8h], eax
cmp dword ptr [edi + eax*4], 0
jne near ptr loc_57d449
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_57d060:
mov ecx, dword ptr [esi + 0D8h]
dec ecx
mov edx, ecx
mov dword ptr [esi + 0D8h], ecx
cmp dword ptr [edi + edx*4], 0
je short loc_57d060
pop edi
pop esi
mov al, bl
pop ebx
ret 8
loc_57d07d:
mov eax, dword ptr [esi + 0D8h]
cmp eax, dword ptr [esi + 0D4h]
je near ptr loc_57d449
push eax
mov dword ptr [esi + 0D4h], eax
call near ptr CSettings__SetCurrentVideoMode
add esp, 4
mov ecx, esi
call near ptr _ZN12CMenuManager18CentreMousePointerEv
mov ecx, esi
mov byte ptr [esi + 0B8h], bl
mov dword ptr [esi + 054h], 5
call near ptr _ZN12CMenuManager12SaveSettingsEv
call near ptr _ZN12CPostEffects36DoScreenModeDependentInitializationsEv
pop edi
pop esi
mov al, bl
pop ebx
ret 8
loc_57d0c6:
mov al, byte ptr [esp + 014h]
test al, al
jne short loc_57d149
mov al, byte ptr [esp + 010h]
test al, al
mov ecx, dword ptr [esi + 0CCh]
jle short loc_57d109
inc ecx
mov eax, ecx
cmp eax, 4
mov dword ptr [esi + 0CCh], ecx
jg short loc_57d0fb
call near ptr _RwD3D9EngineGetMaxMultiSamplingLevels
cmp dword ptr [esi + 0CCh], eax
jbe near ptr loc_57d449
loc_57d0fb:
pop edi
mov dword ptr [esi + 0CCh], ebx
pop esi
mov al, bl
pop ebx
ret 8
loc_57d109:
dec ecx
mov eax, ecx
cmp eax, ebx
mov dword ptr [esi + 0CCh], ecx
jge near ptr loc_57d449
call near ptr _RwD3D9EngineGetMaxMultiSamplingLevels
mov ecx, 4
cmp eax, ecx
jbe short loc_57d136
pop edi
mov dword ptr [esi + 0CCh], ecx
pop esi
mov al, bl
pop ebx
ret 8
loc_57d136:
call near ptr _RwD3D9EngineGetMaxMultiSamplingLevels
pop edi
mov dword ptr [esi + 0CCh], eax
pop esi
mov al, bl
pop ebx
ret 8
loc_57d149:
mov eax, dword ptr [esi + 0CCh]
cmp eax, dword ptr [esi + 0C8h]
je near ptr loc_57d449
push eax
mov dword ptr [esi + 0C8h], eax
call near ptr _RwD3D9ChangeMultiSamplingLevels
mov eax, dword ptr [esi + 0D4h]
push eax
call near ptr CSettings__SetCurrentVideoMode
add esp, 8
mov ecx, esi
call near ptr _ZN12CMenuManager12SaveSettingsEv
pop edi
pop esi
mov al, bl
pop ebx
ret 8
loc_57d185:
mov ecx, offset g_fx
call near ptr _ZN4Fx_c12GetFxQualityEv
cmp eax, 3
mov ecx, offset g_fx
jne short loc_57d1af
push 0
call near ptr _ZN4Fx_c12SetFxQualityE11FxQuality_e
mov ecx, esi
call near ptr _ZN12CMenuManager12SaveSettingsEv
pop edi
pop esi
mov al, bl
pop ebx
ret 8
loc_57d1af:
call near ptr _ZN4Fx_c12GetFxQualityEv
cmp eax, 2
mov ecx, offset g_fx
jne short loc_57d1d4
push 3
call near ptr _ZN4Fx_c12SetFxQualityE11FxQuality_e
mov ecx, esi
call near ptr _ZN12CMenuManager12SaveSettingsEv
pop edi
pop esi
mov al, bl
pop ebx
ret 8
loc_57d1d4:
call near ptr _ZN4Fx_c12GetFxQualityEv
cmp eax, ebx
mov ecx, offset g_fx
jne short loc_57d1f8
push 2
call near ptr _ZN4Fx_c12SetFxQualityE11FxQuality_e
mov ecx, esi
call near ptr _ZN12CMenuManager12SaveSettingsEv
pop edi
pop esi
mov al, bl
pop ebx
ret 8
loc_57d1f8:
call near ptr _ZN4Fx_c12GetFxQualityEv
test eax, eax
jne near ptr loc_57d438
push ebx
mov ecx, offset g_fx
call near ptr _ZN4Fx_c12SetFxQualityE11FxQuality_e
mov ecx, esi
call near ptr _ZN12CMenuManager12SaveSettingsEv
pop edi
pop esi
mov al, bl
pop ebx
ret 8
loc_57d21f:
mov al, byte ptr [esi + 0B0h]
mov cl, byte ptr [esp + 010h]
add al, cl
mov byte ptr [esi + 0B0h], al
jns short loc_57d23a
mov byte ptr [esi + 0B0h], 2
loc_57d23a:
cmp byte ptr [esi + 0B0h], 2
jle near ptr loc_57d438
mov ecx, esi
mov byte ptr [esi + 0B0h], 0
call near ptr _ZN12CMenuManager12SaveSettingsEv
pop edi
pop esi
mov al, bl
pop ebx
ret 8
loc_57d25d:
pop edi
mov byte ptr [esi + 032h], bl
pop esi
mov al, bl
pop ebx
ret 8
loc_57d268:
xor edx, edx
mov dl, byte ptr [eax + unk_8ce040]
mov ecx, esi
push edx
call near ptr _ZN12CMenuManager21SetDefaultPreferencesEa
movsx eax, byte ptr [esi + 015Dh]
imul eax, eax, 0E2h
mov al, byte ptr [eax + unk_8ce040]
cmp al, 01Bh
je short loc_57d29f
cmp al, 024h
jne short loc_57d2ba
mov ecx, offset ControlsManager
call near ptr _ZN24CControllerConfigManager14ReinitControlsEv
jmp short loc_57d2ba
loc_57d29f:
mov ecx, dword ptr [esi + 0C8h]
push ecx
call near ptr _RwD3D9ChangeMultiSamplingLevels
mov edx, dword ptr [esi + 0D4h]
push edx
call near ptr CSettings__SetCurrentVideoMode
add esp, 8
loc_57d2ba:
mov ecx, esi
call near ptr _ZN12CMenuManager12SaveSettingsEv
movsx eax, byte ptr [esi + 015Dh]
imul eax, eax, 0E2h
xor ecx, ecx
mov cl, byte ptr [eax + unk_8ce040]
push ecx
mov ecx, esi
call near ptr _ZN12CMenuManager17SwitchToNewScreenEa
pop edi
mov dword ptr [esi + 01B18h], 2
mov dword ptr [esi + 01AECh], 012Ch
pop esi
mov al, bl
pop ebx
ret 8
loc_57d2fa:
cmp byte ptr [esi + 0D0h], bl
mov ecx, esi
jne short loc_57d313
push 028h
call near ptr _ZN12CMenuManager17SwitchToNewScreenEa
pop edi
pop esi
mov al, bl
pop ebx
ret 8
loc_57d313:
push 027h
call near ptr _ZN12CMenuManager17SwitchToNewScreenEa
pop edi
pop esi
mov al, bl
pop ebx
ret 8
loc_57d322:
mov byte ptr [esi + 0B7h], 0
jmp short loc_57d331
loc_57d32b:
mov byte ptr [esi + 0B7h], bl
loc_57d331:
push 026h
mov ecx, esi
call near ptr _ZN12CMenuManager17SwitchToNewScreenEa
pop edi
mov dword ptr [esi + 090h], 0
pop esi
mov al, bl
pop ebx
ret 8
loc_57d34c:
lea edx, [esi + 038h]
pop edi
mov byte ptr [esi + 01B14h], bl
mov byte ptr [esi + 01B09h], bl
mov byte ptr [esi + 01B08h], bl
mov dword ptr [esi + 01B0Ch], ecx
mov dword ptr [esi + 0F0h], edx
pop esi
mov al, bl
pop ebx
ret 8
loc_57d375:
push 02Bh
mov ecx, esi
call near ptr _ZN12CMenuManager17SwitchToNewScreenEa
pop edi
pop esi
mov al, bl
pop ebx
ret 8
loc_57d386:
push -2
mov ecx, esi
call near ptr _ZN12CMenuManager17SwitchToNewScreenEa
pop edi
pop esi
mov al, bl
pop ebx
ret 8
loc_57d397:
pop edi
mov byte ptr [esi + 01AEBh], bl
pop esi
mov al, bl
pop ebx
ret 8
loc_57d3a5:
mov ecx, dword ptr [esi + 024h]
inc ecx
mov eax, ecx
cmp eax, 2
mov dword ptr [esi + 024h], ecx
jle near ptr loc_57d438
mov ecx, esi
mov dword ptr [esi + 024h], 0
call near ptr _ZN12CMenuManager12SaveSettingsEv
pop edi
pop esi
mov al, bl
pop ebx
ret 8
loc_57d3cd:
cmp byte ptr [esi + 084h], bl
je short loc_57d449
mov byte ptr [esi + 084h], bl
jmp short loc_57d429
loc_57d3dd:
cmp byte ptr [esi + 084h], 2
je short loc_57d449
mov byte ptr [esi + 084h], 2
jmp short loc_57d429
loc_57d3ef:
cmp byte ptr [esi + 084h], 3
je short loc_57d449
mov byte ptr [esi + 084h], 3
jmp short loc_57d429
loc_57d401:
mov al, byte ptr [esi + 084h]
mov ecx, 4
db 03Ah,0C1h ; cmp al, cl
je short loc_57d449
mov byte ptr [esi + 084h], cl
jmp short loc_57d429
loc_57d418:
mov al, byte ptr [esi + 084h]
test al, al
je short loc_57d449
mov byte ptr [esi + 084h], 0
loc_57d429:
push 0
mov ecx, esi
mov byte ptr [esi + 0EBh], bl
call near ptr _ZN12CMenuManager33InitialiseChangedLanguageSettingsEb
loc_57d438:
mov ecx, esi
call near ptr _ZN12CMenuManager12SaveSettingsEv
pop edi
pop esi
mov al, bl
pop ebx
ret 8
loc_57d447:
xor bl, bl
loc_57d449:
pop edi
pop esi
mov al, bl
pop ebx
ret 8
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_57d454:
dd offset loc_57d397
dd offset loc_57d2fa
dd offset loc_57d322
dd offset loc_57d32b
dd offset loc_57cec7
dd offset loc_57d3a5
dd offset loc_57d418
dd offset loc_57d3cd
dd offset loc_57d3dd
dd offset loc_57d3ef
dd offset loc_57d401
dd offset loc_57d185
dd offset loc_57cee1
dd offset loc_57d0c6
dd offset loc_57d34c
dd offset loc_57cd8f
dd offset loc_57cdad
dd offset loc_57cdcd
dd offset loc_57cded
dd offset loc_57ce0d
dd offset loc_57ce2d
dd offset loc_57ce4d
dd offset loc_57d375
dd offset loc_57d25d
dd offset loc_57d386
dd offset loc_57cf9b
dd offset loc_57d268
dd offset loc_57cf5b
dd offset loc_57ce6d
dd offset loc_57ce9a
dd offset loc_57d21f
dd offset loc_57cf1b
dd offset loc_57cf3b
dd offset loc_57d447
loc_57d4dc:
db 00h,01h,02h,03h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h
db 021h,021h,04h,021h,021h,021h,021h,021h,021h,021h,021h,021h,05h,021h,021h,06h
db 07h,08h,09h,0Ah,0Bh,0Ch,0Dh,0Eh,0Fh,010h,011h,012h,013h,014h,015h,016h
db 017h,018h,019h,01Ah,01Bh,01Ch,01Dh,021h,021h,01Eh,01Fh,020h,090h,090h,090h,090h
db 090h,090h,090h,090h
.text ends
end
