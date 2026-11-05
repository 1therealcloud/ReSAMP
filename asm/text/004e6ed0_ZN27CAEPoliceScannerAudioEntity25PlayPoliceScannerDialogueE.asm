.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN27CAEPoliceScannerAudioEntity16s_pPSControllingE:byte
extern _ZN27CAEPoliceScannerAudioEntity18s_bScannerDisabledE:byte
extern _ZN27CAEPoliceScannerAudioEntity23s_nScannerPlaybackStateE:byte
extern _ZN27CAEPoliceScannerAudioEntity28PopulateScannerDialogueListsEP12tScannerSlotS1_:near
extern _ZN27CAEPoliceScannerAudioEntity9PrepSlotsEv:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern unk_8c8144:byte
extern unk_8c8148:byte
extern unk_b61d04:byte
extern unk_b61d08:byte
extern unk_b61d0c:byte
extern unk_b61d10:byte
extern unk_b61d34:byte
extern unk_b61d50:byte
extern unk_b6f065:byte
public _ZN27CAEPoliceScannerAudioEntity25PlayPoliceScannerDialogueEP12tScannerSlotS1_
public loc_4e6f56
public loc_4e6f57
.text segment byte public use32 'CODE'
_ZN27CAEPoliceScannerAudioEntity25PlayPoliceScannerDialogueEP12tScannerSlotS1_:
cmp word ptr ds:[_ZN27CAEPoliceScannerAudioEntity23s_nScannerPlaybackStateE], 0
push esi
mov esi, ecx
jne short loc_4e6f57
mov eax, dword ptr ds:[unk_b61d50]
push edi
mov edi, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
cmp edi, eax
jb short loc_4e6f56
mov al, byte ptr ds:[unk_b6f065]
test al, al
jne short loc_4e6f56
mov al, byte ptr ds:[_ZN27CAEPoliceScannerAudioEntity18s_bScannerDisabledE]
test al, al
jne short loc_4e6f56
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 0Ch]
push eax
push ecx
call near ptr _ZN27CAEPoliceScannerAudioEntity28PopulateScannerDialogueListsEP12tScannerSlotS1_
add esp, 8
mov ecx, esi
mov dword ptr ds:[_ZN27CAEPoliceScannerAudioEntity16s_pPSControllingE], esi
mov word ptr ds:[unk_b61d04], 0
mov dword ptr ds:[unk_b61d10], offset unk_b61d34
call near ptr _ZN27CAEPoliceScannerAudioEntity9PrepSlotsEv
mov edx, dword ptr ds:[unk_8c8144]
mov ecx, dword ptr ds:[unk_8c8148]
lea eax, [edi + edx*1]
add edi, ecx
mov word ptr ds:[_ZN27CAEPoliceScannerAudioEntity23s_nScannerPlaybackStateE], 2
mov dword ptr ds:[unk_b61d0c], eax
mov dword ptr ds:[unk_b61d08], edi
loc_4e6f56:
pop edi
loc_4e6f57:
pop esi
ret 8
db 090h,090h,090h,090h,090h
.text ends
end
