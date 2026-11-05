.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN27CAEPoliceScannerAudioEntity18s_bStoppingScannerE:byte
extern _ZN27CAEPoliceScannerAudioEntity23s_nScannerPlaybackStateE:byte
extern _ZN27CAEPoliceScannerAudioEntity30FinishedPlayingScannerDialogueEv:near
extern _ZN27CAEPoliceScannerAudioEntity8s_pSoundE:byte
extern _ZN8CAESound24SetIndividualEnvironmentEtt:near
extern sub_4e6f60:near
extern unk_8c814c:byte
extern unk_8c8150:byte
public _ZN27CAEPoliceScannerAudioEntity16UpdateParametersEP8CAESounds
public loc_4e75cb
public loc_4e75e3
public loc_4e761e
public loc_4e7625
.text segment byte public use32 'CODE'
_ZN27CAEPoliceScannerAudioEntity16UpdateParametersEP8CAESounds:
mov dx, word ptr [esp + 8]
cmp dx, -1
mov al, byte ptr ds:[_ZN27CAEPoliceScannerAudioEntity18s_bStoppingScannerE]
push esi
mov esi, ecx
jne short loc_4e75cb
test al, al
mov dword ptr ds:[_ZN27CAEPoliceScannerAudioEntity8s_pSoundE], 0
je short loc_4e761e
cmp word ptr ds:[_ZN27CAEPoliceScannerAudioEntity23s_nScannerPlaybackStateE], 0
je short loc_4e7625
mov byte ptr ds:[_ZN27CAEPoliceScannerAudioEntity18s_bStoppingScannerE], 1
call near ptr _ZN27CAEPoliceScannerAudioEntity30FinishedPlayingScannerDialogueEv
pop esi
ret 8
loc_4e75cb:
test al, al
je short loc_4e75e3
mov eax, dword ptr [esp + 8]
fld dword ptr [eax + 014h]
pop esi
fsub dword ptr ds:[unk_8c8150]
fstp dword ptr [eax + 014h]
ret 8
loc_4e75e3:
mov ecx, dword ptr [esp + 8]
mov ax, word ptr [ecx + 070h]
test ax, ax
jle short loc_4e7625
push edi
movsx edi, word ptr ds:[unk_8c814c]
movsx eax, ax
movsx edx, dx
sub eax, edi
cmp edx, eax
pop edi
jle short loc_4e7625
cmp word ptr [ecx], 025h
je short loc_4e7625
push 0
push 4
call near ptr _ZN8CAESound24SetIndividualEnvironmentEtt
mov dword ptr ds:[_ZN27CAEPoliceScannerAudioEntity8s_pSoundE], 0
loc_4e761e:
mov ecx, esi
call near ptr sub_4e6f60
loc_4e7625:
pop esi
ret 8
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
