.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN27CAEPoliceScannerAudioEntity23s_nScannerPlaybackStateE:byte
extern unk_b61d20:byte
extern unk_b61d34:byte
public _ZN27CAEPoliceScannerAudioEntity28PopulateScannerDialogueListsEP12tScannerSlotS1_
public loc_4e6b90
public loc_4e6bb2
.text segment byte public use32 'CODE'
_ZN27CAEPoliceScannerAudioEntity28PopulateScannerDialogueListsEP12tScannerSlotS1_:
cmp word ptr ds:[_ZN27CAEPoliceScannerAudioEntity23s_nScannerPlaybackStateE], 0
jne short loc_4e6bb2
mov ecx, dword ptr [esp + 4]
mov edx, dword ptr [esp + 8]
push esi
sub ecx, offset unk_b61d34
sub edx, offset unk_b61d34
push edi
xor eax, eax
mov esi, 5
jmp short loc_4e6b90
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_4e6b90:
mov edi, dword ptr [ecx + eax*1 + unk_b61d34]
mov dword ptr [eax + unk_b61d34], edi
mov edi, dword ptr [edx + eax*1 + unk_b61d34]
mov dword ptr [eax + unk_b61d20], edi
add eax, 4
dec esi
jne short loc_4e6b90
pop edi
pop esi
loc_4e6bb2:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
