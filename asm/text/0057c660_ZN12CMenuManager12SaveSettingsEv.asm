.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ControlsManager:byte
extern _Z27RwEngineGetCurrentSubSystemv:near
extern _ZN24CControllerConfigManager12SaveSettingsEi:near
extern _ZN4Fx_c12GetFxQualityEv:near
extern _ZN7CCamera20m_fMouseAccelHorzntlE:byte
extern _ZN8CFileMgr17SetDirMyDocumentsEv:near
extern _ZN8CFileMgr5WriteEiPci:near
extern _ZN8CFileMgr6SetDirEPKc:near
extern _ZN8CFileMgr8OpenFileEPKcS1_:near
extern _ZN8CFileMgr9CloseFileEi:near
extern _ZN8CVehicle20m_bEnableMouseFlyingE:byte
extern _ZN8CVehicle22m_bEnableMouseSteeringE:byte
extern _mouseInvertY:byte
extern aGta_sa_set:byte
extern aWB:byte
extern g_fx:byte
extern gta_empty_string:byte
extern unk_865588:byte
public _ZN12CMenuManager12SaveSettingsEv
public loc_57c8d9
.text segment byte public use32 'CODE'
_ZN12CMenuManager12SaveSettingsEv:
sub esp, 0Ch
push esi
push edi
mov edi, ecx
call near ptr _ZN8CFileMgr17SetDirMyDocumentsEv
push offset aWB
push offset aGta_sa_set
call near ptr _ZN8CFileMgr8OpenFileEPKcS1_
mov esi, eax
add esp, 8
test esi, esi
mov byte ptr [esp + 9], 054h
mov byte ptr [esp + 0Ah], 01Dh
mov byte ptr [esp + 0Bh], 05Fh
je near ptr loc_57c8d9
push 4
push offset unk_865588
push esi
call near ptr _ZN8CFileMgr5WriteEiPci
add esp, 0Ch
push esi
mov ecx, offset ControlsManager
call near ptr _ZN24CControllerConfigManager12SaveSettingsEi
push 4
push offset _ZN7CCamera20m_fMouseAccelHorzntlE
push esi
call near ptr _ZN8CFileMgr5WriteEiPci
push 1
push offset _mouseInvertY
push esi
call near ptr _ZN8CFileMgr5WriteEiPci
push 1
push offset _ZN8CVehicle22m_bEnableMouseSteeringE
push esi
call near ptr _ZN8CFileMgr5WriteEiPci
push 1
push offset _ZN8CVehicle20m_bEnableMouseFlyingE
push esi
call near ptr _ZN8CFileMgr5WriteEiPci
push 1
lea eax, [edi + 04Fh]
push eax
push esi
call near ptr _ZN8CFileMgr5WriteEiPci
push 1
lea ecx, [edi + 050h]
push ecx
push esi
call near ptr _ZN8CFileMgr5WriteEiPci
add esp, 048h
push 1
lea edx, [edi + 052h]
push edx
push esi
call near ptr _ZN8CFileMgr5WriteEiPci
push 1
lea eax, [edi + 04Dh]
push eax
push esi
call near ptr _ZN8CFileMgr5WriteEiPci
push 1
lea ecx, [edi + 051h]
push ecx
push esi
call near ptr _ZN8CFileMgr5WriteEiPci
push 4
lea edx, [edi + 03Ch]
push edx
push esi
call near ptr _ZN8CFileMgr5WriteEiPci
push 1
lea eax, [edi + 0C4h]
push eax
push esi
call near ptr _ZN8CFileMgr5WriteEiPci
push 1
lea ecx, [edi + 0C5h]
push ecx
push esi
call near ptr _ZN8CFileMgr5WriteEiPci
add esp, 048h
push 4
lea edx, [edi + 0C8h]
push edx
push esi
call near ptr _ZN8CFileMgr5WriteEiPci
add esp, 0Ch
mov ecx, offset g_fx
call near ptr _ZN4Fx_c12GetFxQualityEv
mov dword ptr [esp + 0Ch], eax
push 4
lea eax, [esp + 010h]
push eax
push esi
call near ptr _ZN8CFileMgr5WriteEiPci
push 1
lea ecx, [esp + 019h]
push ecx
push esi
call near ptr _ZN8CFileMgr5WriteEiPci
push 4
lea edx, [edi + 040h]
push edx
push esi
call near ptr _ZN8CFileMgr5WriteEiPci
push 1
lea eax, [edi + 044h]
push eax
push esi
call near ptr _ZN8CFileMgr5WriteEiPci
push 1
lea ecx, [edi + 04Bh]
push ecx
push esi
call near ptr _ZN8CFileMgr5WriteEiPci
push 1
lea edx, [edi + 04Ch]
push edx
push esi
call near ptr _ZN8CFileMgr5WriteEiPci
add esp, 048h
push 4
lea eax, [edi + 0D4h]
push eax
push esi
call near ptr _ZN8CFileMgr5WriteEiPci
push 1
lea ecx, [edi + 0D0h]
push ecx
push esi
call near ptr _ZN8CFileMgr5WriteEiPci
push 1
lea edx, [edi + 084h]
push edx
push esi
call near ptr _ZN8CFileMgr5WriteEiPci
push 1
lea eax, [edi + 021h]
push eax
push esi
call near ptr _ZN8CFileMgr5WriteEiPci
push 4
lea ecx, [edi + 024h]
push ecx
push esi
call near ptr _ZN8CFileMgr5WriteEiPci
push 1
lea edx, [edi + 0B0h]
push edx
push esi
call near ptr _ZN8CFileMgr5WriteEiPci
add esp, 048h
push 1
lea eax, [edi + 0E8h]
push eax
push esi
call near ptr _ZN8CFileMgr5WriteEiPci
push 1
lea ecx, [esp + 01Ah]
push ecx
push esi
call near ptr _ZN8CFileMgr5WriteEiPci
push 1
lea edx, [edi + 0B1h]
push edx
push esi
call near ptr _ZN8CFileMgr5WriteEiPci
push 1
lea eax, [edi + 0B2h]
push eax
push esi
call near ptr _ZN8CFileMgr5WriteEiPci
push 1
lea ecx, [edi + 0B3h]
push ecx
push esi
call near ptr _ZN8CFileMgr5WriteEiPci
push 1
lea edx, [edi + 0B4h]
push edx
push esi
call near ptr _ZN8CFileMgr5WriteEiPci
add esp, 048h
push 1
lea eax, [edi + 0B5h]
push eax
push esi
call near ptr _ZN8CFileMgr5WriteEiPci
push 1
lea ecx, [edi + 0B6h]
push ecx
push esi
call near ptr _ZN8CFileMgr5WriteEiPci
push 1
lea edx, [edi + 04Ah]
push edx
push esi
call near ptr _ZN8CFileMgr5WriteEiPci
push 4
add edi, 0ACh
push edi
push esi
call near ptr _ZN8CFileMgr5WriteEiPci
call near ptr _Z27RwEngineGetCurrentSubSystemv
mov dword ptr [esp + 040h], eax
push 4
lea eax, [esp + 044h]
push eax
push esi
call near ptr _ZN8CFileMgr5WriteEiPci
push 1
lea ecx, [esp + 04Bh]
push ecx
push esi
call near ptr _ZN8CFileMgr5WriteEiPci
add esp, 048h
push esi
call near ptr _ZN8CFileMgr9CloseFileEi
add esp, 4
loc_57c8d9:
push offset gta_empty_string
call near ptr _ZN8CFileMgr6SetDirEPKc
add esp, 4
pop edi
pop esi
add esp, 0Ch
ret
db 090h,090h,090h,090h
.text ends
end
