.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN27CAEPoliceScannerAudioEntity18s_bScannerDisabledE:byte
extern _ZN27CAEPoliceScannerAudioEntity23s_nScannerPlaybackStateE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern unk_b61d50:byte
extern unk_b6f065:byte
public _ZN27CAEPoliceScannerAudioEntity27CanWePlayNewScannerDialogueEv
public loc_4e6c0a
public loc_4e6c0d
.text segment byte public use32 'CODE'
_ZN27CAEPoliceScannerAudioEntity27CanWePlayNewScannerDialogueEv:
cmp word ptr ds:[_ZN27CAEPoliceScannerAudioEntity23s_nScannerPlaybackStateE], 0
je short loc_4e6c0d
loc_4e6c0a:
xor al, al
ret
loc_4e6c0d:
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
cmp eax, dword ptr ds:[unk_b61d50]
jb short loc_4e6c0a
mov al, byte ptr ds:[unk_b6f065]
test al, al
jne short loc_4e6c0a
mov al, byte ptr ds:[_ZN27CAEPoliceScannerAudioEntity18s_bScannerDisabledE]
test al, al
sete al
ret
db 090h,090h
.text ends
end
