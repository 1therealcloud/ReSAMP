.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AEAudioHardware:byte
extern _ZN10CStreaming10IsVeryBusyEv:near
extern _ZN16CAEAudioHardware9LoadSoundEtts:near
extern _ZN27CAEPoliceScannerAudioEntity23s_nScannerPlaybackStateE:byte
extern sub_4d8ef0:near
extern unk_b61d10:byte
extern unk_b61d14:byte
public sub_4e6cd0
public loc_4e6d00
public loc_4e6d36
public loc_4e6d3a
public loc_4e6d74
public loc_4e6d7e
public loc_4e6d83
public loc_4e6da9
.text segment byte public use32 'CODE'
sub_4e6cd0:
push ecx
mov ecx, dword ptr ds:[unk_b61d10]
test ecx, ecx
push ebx
mov bl, 1
je near ptr loc_4e6da9
push ebp
push esi
push edi
mov ebp, 021h
xor esi, esi
mov edi, offset unk_b61d14
mov dword ptr [esp + 010h], 5
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_4e6d00:
movsx eax, word ptr [edi]
sub eax, 0
je short loc_4e6d3a
sub eax, 2
jne short loc_4e6d83
xor eax, eax
mov ax, word ptr [esi + ecx*1 + 2]
movzx ecx, word ptr [esi + ecx*1]
push ebp
push eax
push ecx
mov ecx, offset AEAudioHardware
call near ptr sub_4d8ef0
test al, al
mov ecx, dword ptr ds:[unk_b61d10]
je short loc_4e6d36
mov word ptr [edi], 3
jmp short loc_4e6d83
loc_4e6d36:
xor bl, bl
jmp short loc_4e6d83
loc_4e6d3a:
cmp word ptr [esi + ecx*1], 0
jl short loc_4e6d7e
cmp word ptr [esi + ecx*1 + 2], 0
jl short loc_4e6d7e
call near ptr _ZN10CStreaming10IsVeryBusyEv
test al, al
jne short loc_4e6d74
mov eax, dword ptr ds:[unk_b61d10]
xor edx, edx
mov dx, word ptr [esi + eax*1 + 2]
movzx eax, word ptr [esi + eax*1]
push ebp
mov ecx, offset AEAudioHardware
push edx
push eax
call near ptr _ZN16CAEAudioHardware9LoadSoundEtts
mov word ptr [edi], 2
loc_4e6d74:
mov ecx, dword ptr ds:[unk_b61d10]
xor bl, bl
jmp short loc_4e6d83
loc_4e6d7e:
mov word ptr [edi], 1
loc_4e6d83:
mov eax, dword ptr [esp + 010h]
inc ebp
add esi, 4
add edi, 2
dec eax
mov dword ptr [esp + 010h], eax
jne near ptr loc_4e6d00
test bl, bl
pop edi
pop esi
pop ebp
je short loc_4e6da9
mov word ptr ds:[_ZN27CAEPoliceScannerAudioEntity23s_nScannerPlaybackStateE], 4
loc_4e6da9:
pop ebx
pop ecx
ret
db 090h,090h,090h,090h
.text ends
end
