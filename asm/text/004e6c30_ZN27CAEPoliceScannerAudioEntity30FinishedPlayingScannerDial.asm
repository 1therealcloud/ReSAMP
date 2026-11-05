.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AudioEngine:byte
extern _ZN12CAudioEngine24ReportFrontendAudioEventEiff:near
extern _ZN27CAEPoliceScannerAudioEntity16s_pPSControllingE:byte
extern _ZN27CAEPoliceScannerAudioEntity18s_bStoppingScannerE:byte
extern _ZN27CAEPoliceScannerAudioEntity23s_nScannerPlaybackStateE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern unk_8c8140:byte
extern unk_b61cf8:byte
extern unk_b61d10:byte
extern unk_b61d14:byte
extern unk_b61d18:byte
extern unk_b61d1c:byte
extern unk_b61d20:byte
extern unk_b61d22:byte
extern unk_b61d34:byte
extern unk_b61d36:byte
extern unk_b61d50:byte
public _ZN27CAEPoliceScannerAudioEntity30FinishedPlayingScannerDialogueEv
public loc_4e6ca0
.text segment byte public use32 'CODE'
_ZN27CAEPoliceScannerAudioEntity30FinishedPlayingScannerDialogueEv:
push ebx
push 03F800000h
xor ebx, ebx
push ebx
push 030h
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine24ReportFrontendAudioEventEiff
mov eax, dword ptr ds:[unk_8c8140]
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov edx, 010001h
mov dword ptr ds:[unk_b61d14], edx
add ecx, eax
mov dword ptr ds:[unk_b61d18], edx
mov dword ptr ds:[unk_b61d50], ecx
mov word ptr ds:[_ZN27CAEPoliceScannerAudioEntity23s_nScannerPlaybackStateE], bx
mov dword ptr ds:[_ZN27CAEPoliceScannerAudioEntity16s_pPSControllingE], ebx
mov dword ptr ds:[unk_b61d10], ebx
mov byte ptr ds:[_ZN27CAEPoliceScannerAudioEntity18s_bStoppingScannerE], bl
mov dword ptr ds:[unk_b61cf8], ebx
mov word ptr ds:[unk_b61d1c], dx
xor eax, eax
mov edx, 5
or ecx, 0FFFFFFFFh
pop ebx
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_4e6ca0:
mov word ptr [eax + unk_b61d36], cx
mov word ptr [eax + unk_b61d34], cx
mov word ptr [eax + unk_b61d22], cx
mov word ptr [eax + unk_b61d20], cx
add eax, 4
dec edx
jne short loc_4e6ca0
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
