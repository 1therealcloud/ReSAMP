.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AESoundManager:byte
extern AudioEngine:byte
extern _ZN12CAudioEngine24ReportFrontendAudioEventEiff:near
extern _ZN14CAEAudioEntity20m_pAudioEventVolumesE:byte
extern _ZN15CAESoundManager15RequestNewSoundEP8CAESound:near
extern _ZN27CAEPoliceScannerAudioEntity23s_nScannerPlaybackStateE:byte
extern _ZN27CAEPoliceScannerAudioEntity30FinishedPlayingScannerDialogueEv:near
extern _ZN27CAEPoliceScannerAudioEntity8s_pSoundE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs:near
extern _ZN8CAESoundD2Ev:near
extern _eh_handler_4e6f60:near
extern unk_8c8148:byte
extern unk_b61cf8:byte
extern unk_b61d04:byte
extern unk_b61d08:byte
extern unk_b61d0c:byte
extern unk_b61d10:byte
extern unk_b61d14:byte
extern unk_b61d20:byte
extern unk_b61d54:byte
public sub_4e6f60
public loc_4e6fb0
public loc_4e6fc5
public loc_4e6fcf
public loc_4e6fd1
public loc_4e6fe0
public loc_4e6ff8
public loc_4e7060
public loc_4e707f
public loc_4e7144
public loc_4e7149
public loc_4e717f
public loc_4e7184
.text segment byte public use32 'CODE'
sub_4e6f60:
push -1
push offset _eh_handler_4e6f60
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 088h
push ebp
push esi
mov dword ptr [esp + 024h], 0
mov dword ptr [esp + 098h], 0
mov dword ptr [esp + 010h], 0
mov dword ptr [esp + 014h], 03F800000h
mov dword ptr [esp + 018h], 0
xor eax, eax
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_4e6fb0:
movsx edx, ax
cmp word ptr [edx*2 + unk_b61d14], 5
je short loc_4e6fc5
inc eax
db 066h,03Dh,05h,00h ; cmp ax, 5
jl short loc_4e6fb0
loc_4e6fc5:
db 066h,03Dh,05h,00h ; cmp ax, 5
jne short loc_4e6fcf
xor eax, eax
jmp short loc_4e6fd1
loc_4e6fcf:
jge short loc_4e6ff8
loc_4e6fd1:
mov edx, 3
jmp short loc_4e6fe0
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
nop
loc_4e6fe0:
movsx esi, ax
cmp word ptr [esi*2 + unk_b61d14], dx
je near ptr loc_4e707f
inc eax
db 066h,03Dh,05h,00h ; cmp ax, 5
jl short loc_4e6fe0
loc_4e6ff8:
fld dword ptr ds:[unk_b61d54]
push 03F800000h
fadd dword ptr ds:[unk_b61cf8]
push ecx
mov ecx, offset AudioEngine
fstp dword ptr [esp]
push 031h
call near ptr _ZN12CAudioEngine24ReportFrontendAudioEventEiff
push 03F800000h
push 0
push 030h
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine24ReportFrontendAudioEventEiff
cmp word ptr ds:[unk_b61d04], 0
jne near ptr loc_4e717f
mov eax, offset unk_b61d20
mov dword ptr ds:[unk_b61d10], eax
mov word ptr ds:[unk_b61d04], 1
mov ecx, offset unk_b61d14
mov edx, 5
jmp short loc_4e7060
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_4e7060:
cmp word ptr [eax], 0
jl near ptr loc_4e7144
cmp word ptr [eax + 2], 0
jl near ptr loc_4e7144
mov word ptr [ecx], 0
jmp near ptr loc_4e7149
loc_4e707f:
db 066h,03Dh,05h,00h ; cmp ax, 5
jge near ptr loc_4e6ff8
mov edx, dword ptr ds:[_ZN14CAEAudioEntity20m_pAudioEventVolumesE]
movsx edx, byte ptr [edx + 0A4h]
mov ebp, dword ptr [esp + 010h]
push 0
mov dword ptr [esp + 0Ch], edx
push 0
push 0
fild dword ptr [esp + 014h]
push 0
push 03F800000h
push 03F800000h
fadd dword ptr ds:[unk_b61cf8]
push 03F800000h
movsx esi, ax
fstp dword ptr [esp + 024h]
mov edx, dword ptr [esp + 024h]
push edx
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], ebp
mov ebp, dword ptr [esp + 040h]
mov dword ptr [edx + 4], ebp
mov ebp, dword ptr [esp + 044h]
push ecx
mov ecx, dword ptr ds:[unk_b61d10]
mov dword ptr [edx + 8], ebp
xor edx, edx
mov dx, word ptr [ecx + esi*4 + 2]
add eax, 021h
lea ecx, [esp + 04Ch]
mov dword ptr [esp + 03Ch], esi
push edx
push eax
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
fild dword ptr [esp + 0Ch]
lea eax, [esp + 01Ch]
push eax
mov ecx, offset AESoundManager
fstp dword ptr [esp + 030h]
mov word ptr [esp + 076h], 0107h
mov dword ptr [esp + 02Ch], 0A4h
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
test eax, eax
mov dword ptr ds:[_ZN27CAEPoliceScannerAudioEntity8s_pSoundE], eax
je short loc_4e7184
mov word ptr [esi*2 + unk_b61d14], 5
mov word ptr ds:[_ZN27CAEPoliceScannerAudioEntity23s_nScannerPlaybackStateE], 7
jmp short loc_4e7184
loc_4e7144:
mov word ptr [ecx], 1
loc_4e7149:
add eax, 4
add ecx, 2
dec edx
jne near ptr loc_4e7060
mov ecx, dword ptr ds:[unk_8c8148]
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add edx, ecx
mov dword ptr ds:[unk_b61d0c], 0
mov dword ptr ds:[unk_b61d08], edx
mov word ptr ds:[_ZN27CAEPoliceScannerAudioEntity23s_nScannerPlaybackStateE], 2
jmp short loc_4e7184
loc_4e717f:
call near ptr _ZN27CAEPoliceScannerAudioEntity30FinishedPlayingScannerDialogueEv
loc_4e7184:
lea ecx, [esp + 01Ch]
mov dword ptr [esp + 098h], 0FFFFFFFFh
call near ptr _ZN8CAESoundD2Ev
mov ecx, dword ptr [esp + 090h]
pop esi
mov dword ptr fs:[0], ecx
pop ebp
add esp, 094h
ret
db 090h
.text ends
end
