.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AudioEngine:byte
extern ControlsManager:byte
extern OutputString:byte
extern TheText:byte
extern _CGamma__setGamma:near
extern _ZN12CAudioEngine11RetuneRadioEa:near
extern _ZN12CAudioEngine19SetBassEnhanceOnOffEh:near
extern _ZN12CAudioEngine20SetMusicMasterVolumeEa:near
extern _ZN12CAudioEngine22SetEffectsMasterVolumeEa:near
extern _ZN12CAudioEngine23SetRadioAutoRetuneOnOffEh:near
extern _ZN12CMenuManager21SetDefaultPreferencesEa:near
extern _ZN12CMenuManager33InitialiseChangedLanguageSettingsEb:near
extern _ZN24CControllerConfigManager12LoadSettingsEi:near
extern _ZN4Fx_c12SetFxQualityE11FxQuality_e:near
extern _ZN5CText4LoadEh:near
extern _ZN7CCamera20m_bUseMouse3rdPersonE:byte
extern _ZN7CCamera20m_fMouseAccelHorzntlE:byte
extern _ZN8CFileMgr17SetDirMyDocumentsEv:near
extern _ZN8CFileMgr4ReadEiPci:near
extern _ZN8CFileMgr4SeekEiii:near
extern _ZN8CFileMgr6SetDirEPKc:near
extern _ZN8CFileMgr8OpenFileEPKcS1_:near
extern _ZN8CFileMgr9CloseFileEi:near
extern _ZN8CVehicle20m_bEnableMouseFlyingE:byte
extern _ZN8CVehicle22m_bEnableMouseSteeringE:byte
extern _ZN9CRenderer15ms_lodDistScaleE:byte
extern __imp__OutputDebugStringA@4:byte
extern _mouseInvertY:byte
extern aGta_sa_set:byte
extern aThisFileIsNotV:byte
extern g_fx:byte
extern gamma:byte
extern gta_empty_string:byte
extern mode:byte
extern strncmp:near
extern unk_863a44:byte
extern unk_ba6795:byte
extern unk_ba6797:byte
extern unk_ba6798:byte
extern unk_ba6799:byte
public _ZN12CMenuManager12LoadSettingsEv
public loc_57ccab
public loc_57ccb4
public loc_57cced
public loc_57ccf8
.text segment byte public use32 'CODE'
_ZN12CMenuManager12LoadSettingsEv:
sub esp, 044h
push esi
push edi
mov edi, ecx
call near ptr _ZN8CFileMgr17SetDirMyDocumentsEv
push offset mode
push offset aGta_sa_set
call near ptr _ZN8CFileMgr8OpenFileEPKcS1_
mov esi, eax
add esp, 8
test esi, esi
je near ptr loc_57ccf8
movsx eax, byte ptr [edi + 084h]
push ebx
push ebp
lea ebp, [edi + 084h]
push 01Dh
lea ecx, [esp + 024h]
push ecx
push esi
mov dword ptr [esp + 024h], eax
mov byte ptr ds:[_mouseInvertY], 1
mov dword ptr [esp + 020h], 0
call near ptr _ZN8CFileMgr4ReadEiPci
push 01Ah
lea edx, [esp + 030h]
push offset aThisFileIsNotV
push edx
call near ptr strncmp
add esp, 018h
test eax, eax
je near ptr loc_57ccb4
push 0
push 0
push esi
call near ptr _ZN8CFileMgr4SeekEiii
push 4
lea eax, [esp + 024h]
push eax
push esi
call near ptr _ZN8CFileMgr4ReadEiPci
mov eax, dword ptr [esp + 02Ch]
add esp, 018h
cmp eax, 6
jl near ptr loc_57ccb4
push esi
mov ecx, offset ControlsManager
call near ptr _ZN24CControllerConfigManager12LoadSettingsEi
test al, al
je near ptr loc_57ccb4
push 4
push offset _ZN7CCamera20m_fMouseAccelHorzntlE
push esi
call near ptr _ZN8CFileMgr4ReadEiPci
push 1
push offset _mouseInvertY
push esi
call near ptr _ZN8CFileMgr4ReadEiPci
push 1
push offset _ZN8CVehicle22m_bEnableMouseSteeringE
push esi
call near ptr _ZN8CFileMgr4ReadEiPci
push 1
push offset _ZN8CVehicle20m_bEnableMouseFlyingE
push esi
call near ptr _ZN8CFileMgr4ReadEiPci
push 1
lea ecx, [edi + 04Fh]
push ecx
push esi
call near ptr _ZN8CFileMgr4ReadEiPci
push 1
lea edx, [edi + 050h]
push edx
push esi
call near ptr _ZN8CFileMgr4ReadEiPci
add esp, 048h
push 1
lea ebx, [edi + 052h]
push ebx
push esi
call near ptr _ZN8CFileMgr4ReadEiPci
push 1
lea eax, [edi + 04Dh]
push eax
push esi
call near ptr _ZN8CFileMgr4ReadEiPci
push 1
lea ecx, [edi + 051h]
push ecx
push esi
call near ptr _ZN8CFileMgr4ReadEiPci
lea eax, [edi + 03Ch]
push 4
push eax
push esi
call near ptr _ZN8CFileMgr4ReadEiPci
push 1
lea edx, [edi + 0C4h]
push edx
push esi
call near ptr _ZN8CFileMgr4ReadEiPci
push 1
lea eax, [edi + 0C5h]
push eax
push esi
call near ptr _ZN8CFileMgr4ReadEiPci
add esp, 048h
lea eax, [edi + 0CCh]
push 4
push eax
push esi
call near ptr _ZN8CFileMgr4ReadEiPci
push 4
lea ecx, [esp + 02Ch]
push ecx
push esi
call near ptr _ZN8CFileMgr4ReadEiPci
push 1
lea edx, [esp + 02Dh]
push edx
push esi
call near ptr _ZN8CFileMgr4ReadEiPci
lea eax, [edi + 040h]
push 4
push eax
push esi
call near ptr _ZN8CFileMgr4ReadEiPci
push 1
lea eax, [edi + 044h]
push eax
push esi
call near ptr _ZN8CFileMgr4ReadEiPci
push 1
lea ecx, [edi + 04Bh]
push ecx
push esi
call near ptr _ZN8CFileMgr4ReadEiPci
add esp, 048h
push 1
lea edx, [edi + 04Ch]
push edx
push esi
call near ptr _ZN8CFileMgr4ReadEiPci
push 4
lea eax, [edi + 0D8h]
push eax
push esi
call near ptr _ZN8CFileMgr4ReadEiPci
lea eax, [edi + 0D0h]
push 1
push eax
push esi
call near ptr _ZN8CFileMgr4ReadEiPci
push 1
push ebp
push esi
call near ptr _ZN8CFileMgr4ReadEiPci
push 1
lea ecx, [edi + 021h]
push ecx
push esi
call near ptr _ZN8CFileMgr4ReadEiPci
push 4
lea edx, [edi + 024h]
push edx
push esi
call near ptr _ZN8CFileMgr4ReadEiPci
add esp, 048h
push 1
lea eax, [edi + 0B0h]
push eax
push esi
call near ptr _ZN8CFileMgr4ReadEiPci
push 1
lea ecx, [edi + 0E8h]
push ecx
push esi
call near ptr _ZN8CFileMgr4ReadEiPci
push 1
lea edx, [esp + 02Eh]
push edx
push esi
call near ptr _ZN8CFileMgr4ReadEiPci
push 1
lea eax, [edi + 0B1h]
push eax
push esi
call near ptr _ZN8CFileMgr4ReadEiPci
push 1
lea ecx, [edi + 0B2h]
push ecx
push esi
call near ptr _ZN8CFileMgr4ReadEiPci
push 1
lea edx, [edi + 0B3h]
push edx
push esi
call near ptr _ZN8CFileMgr4ReadEiPci
add esp, 048h
push 1
lea eax, [edi + 0B4h]
push eax
push esi
call near ptr _ZN8CFileMgr4ReadEiPci
push 1
lea ecx, [edi + 0B5h]
push ecx
push esi
call near ptr _ZN8CFileMgr4ReadEiPci
push 1
lea edx, [edi + 0B6h]
push edx
push esi
call near ptr _ZN8CFileMgr4ReadEiPci
push 1
lea eax, [edi + 04Ah]
push eax
push esi
call near ptr _ZN8CFileMgr4ReadEiPci
push 4
lea ecx, [edi + 0ACh]
push ecx
push esi
call near ptr _ZN8CFileMgr4ReadEiPci
push 4
lea edx, [edi + 0DCh]
push edx
push esi
call near ptr _ZN8CFileMgr4ReadEiPci
add esp, 048h
push 1
lea eax, [esp + 017h]
push eax
push esi
call near ptr _ZN8CFileMgr4ReadEiPci
mov al, byte ptr [esp + 01Dh]
add esp, 0Ch
cmp al, 054h
jne near ptr loc_57ccb4
cmp byte ptr [esp + 012h], 01Dh
jne near ptr loc_57ccb4
cmp byte ptr [esp + 013h], 05Fh
jne near ptr loc_57ccb4
mov dl, byte ptr [edi + 0D0h]
mov eax, dword ptr [esp + 01Ch]
test dl, dl
sete cl
mov byte ptr ds:[_ZN7CCamera20m_bUseMouse3rdPersonE], cl
mov edx, dword ptr [edi + 040h]
push eax
mov ecx, offset g_fx
mov dword ptr ds:[_ZN9CRenderer15ms_lodDistScaleE], edx
call near ptr _ZN4Fx_c12SetFxQualityE11FxQuality_e
fild dword ptr [edi + 03Ch]
push 1
push ecx
fmul dword ptr ds:[unk_863a44]
mov ecx, offset gamma
fstp dword ptr [esp]
call near ptr _CGamma__setGamma
mov ecx, dword ptr [edi + 0CCh]
mov dword ptr [edi + 0C8h], ecx
xor edx, edx
mov byte ptr [edi + 01ADEh], 1
mov dl, byte ptr ds:[unk_ba6798]
mov ecx, offset AudioEngine
push edx
call near ptr _ZN12CAudioEngine20SetMusicMasterVolumeEa
xor eax, eax
mov al, byte ptr ds:[unk_ba6797]
mov ecx, offset AudioEngine
push eax
call near ptr _ZN12CAudioEngine22SetEffectsMasterVolumeEa
xor ecx, ecx
mov cl, byte ptr ds:[unk_ba6799]
push ecx
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine19SetBassEnhanceOnOffEh
xor edx, edx
mov dl, byte ptr ds:[unk_ba6795]
mov ecx, offset AudioEngine
push edx
call near ptr _ZN12CAudioEngine23SetRadioAutoRetuneOnOffEh
xor eax, eax
mov al, byte ptr [ebx]
mov ecx, offset AudioEngine
push eax
call near ptr _ZN12CAudioEngine11RetuneRadioEa
movsx ecx, byte ptr [ebp]
cmp ecx, dword ptr [esp + 018h]
je short loc_57ccab
push 0
mov ecx, offset TheText
mov byte ptr [edi + 08Ch], 1
call near ptr _ZN5CText4LoadEh
push 0
mov ecx, edi
mov byte ptr [edi + 0EBh], 1
call near ptr _ZN12CMenuManager33InitialiseChangedLanguageSettingsEb
push offset OutputString
call dword ptr ds:[__imp__OutputDebugStringA@4]
jmp short loc_57cced
loc_57ccab:
mov byte ptr [edi + 08Ch], 0
jmp short loc_57cced
loc_57ccb4:
push 3
mov ecx, edi
call near ptr _ZN12CMenuManager21SetDefaultPreferencesEa
push 4
mov ecx, edi
call near ptr _ZN12CMenuManager21SetDefaultPreferencesEa
push 01Bh
mov ecx, edi
call near ptr _ZN12CMenuManager21SetDefaultPreferencesEa
push 024h
mov ecx, edi
call near ptr _ZN12CMenuManager21SetDefaultPreferencesEa
mov dl, byte ptr [esp + 018h]
mov dword ptr [edi + 0DCh], 0
mov byte ptr [ebp], dl
mov byte ptr [edi + 052h], 1
loc_57cced:
push esi
call near ptr _ZN8CFileMgr9CloseFileEi
add esp, 4
pop ebp
pop ebx
loc_57ccf8:
push offset gta_empty_string
call near ptr _ZN8CFileMgr6SetDirEPKc
add esp, 4
pop edi
pop esi
add esp, 044h
ret
db 090h,090h,090h,090h,090h
.text ends
end
