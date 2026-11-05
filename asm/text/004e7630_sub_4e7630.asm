.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AudioEngine:byte
extern _ZN12CAudioEngine24ReportFrontendAudioEventEiff:near
extern _ZN21CAEVehicleAudioEntity25s_pPlayerAttachedForRadioE:byte
extern _ZN27CAEPoliceScannerAudioEntity16s_pPSControllingE:byte
extern _ZN27CAEPoliceScannerAudioEntity18s_bStoppingScannerE:byte
extern _ZN27CAEPoliceScannerAudioEntity23s_nScannerPlaybackStateE:byte
extern _ZN27CAEPoliceScannerAudioEntity30FinishedPlayingScannerDialogueEv:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern sub_4e6cd0:near
extern sub_4e6f60:near
extern unk_8c8154:byte
extern unk_8c8158:byte
extern unk_8c815c:byte
extern unk_b61cf8:byte
extern unk_b61d08:byte
extern unk_b61d0c:byte
extern unk_b61d54:byte
extern unk_b6f065:byte
public sub_4e7630
public loc_4e764e
public loc_4e7654
public loc_4e7667
public loc_4e7685
public loc_4e76b0
public loc_4e76bc
public nullsub_75
public loc_4e771b
public loc_4e771f
public loc_4e7724
public loc_4e774c
.text segment byte public use32 'CODE'
sub_4e7630:
mov al, byte ptr ds:[unk_b6f065]
test al, al
mov ax, word ptr ds:[_ZN27CAEPoliceScannerAudioEntity23s_nScannerPlaybackStateE]
je short loc_4e764e
test ax, ax
je short loc_4e764e
mov cl, 1
mov byte ptr ds:[_ZN27CAEPoliceScannerAudioEntity18s_bStoppingScannerE], cl
jmp short loc_4e7654
loc_4e764e:
mov cl, byte ptr ds:[_ZN27CAEPoliceScannerAudioEntity18s_bStoppingScannerE]
loc_4e7654:
movsx eax, ax
cmp eax, 7
db 0Fh,087h,0BAh,00h,00h,00h ; ja 0x4e771a
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x4e774c]
dd offset loc_4e774c
loc_4e7667:
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
cmp eax, dword ptr ds:[unk_b61d08]
ja near ptr loc_4e771f
test cl, cl
jne near ptr loc_4e771f
jmp near ptr sub_4e6cd0
loc_4e7685:
test cl, cl
jne near ptr loc_4e771f
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
cmp ecx, dword ptr ds:[unk_b61d0c]
jb short nullsub_75
mov eax, dword ptr ds:[_ZN21CAEVehicleAudioEntity25s_pPlayerAttachedForRadioE]
test eax, eax
je short loc_4e76b0
mov dword ptr ds:[unk_b61cf8], 0
jmp short loc_4e76bc
loc_4e76b0:
mov edx, dword ptr ds:[unk_8c815c]
mov dword ptr ds:[unk_b61cf8], edx
loc_4e76bc:
fld dword ptr ds:[unk_b61d54]
push 03F800000h
fadd dword ptr ds:[unk_b61cf8]
push ecx
mov ecx, offset AudioEngine
fstp dword ptr [esp]
push 031h
call near ptr _ZN12CAudioEngine24ReportFrontendAudioEventEiff
fld dword ptr ds:[unk_8c8158]
fadd dword ptr ds:[unk_b61cf8]
push 03F800000h
push ecx
mov ecx, offset AudioEngine
fstp dword ptr [esp]
push 02Fh
call near ptr _ZN12CAudioEngine24ReportFrontendAudioEventEiff
mov eax, dword ptr ds:[unk_8c8154]
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add ecx, eax
mov dword ptr ds:[unk_b61d0c], ecx
mov word ptr ds:[_ZN27CAEPoliceScannerAudioEntity23s_nScannerPlaybackStateE], 5
nullsub_75:
ret
loc_4e771b:
test cl, cl
je short loc_4e7724
loc_4e771f:
jmp near ptr _ZN27CAEPoliceScannerAudioEntity30FinishedPlayingScannerDialogueEv
loc_4e7724:
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
cmp edx, dword ptr ds:[unk_b61d0c]
jb short nullsub_75
mov ecx, dword ptr ds:[_ZN27CAEPoliceScannerAudioEntity16s_pPSControllingE]
test ecx, ecx
je short nullsub_75
mov word ptr ds:[_ZN27CAEPoliceScannerAudioEntity23s_nScannerPlaybackStateE], 7
jmp near ptr sub_4e6f60
mov edi, edi
loc_4e774c:
dd offset nullsub_75
dd offset nullsub_75
dd offset loc_4e7667
dd offset nullsub_75
dd offset loc_4e7685
dd offset loc_4e771b
dd offset nullsub_75
dd offset nullsub_75
nop
nop
nop
nop
.text ends
end
