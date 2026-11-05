.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AEAudioHardware:byte
extern _ZN16CAEAudioHardware9LoadSoundEtts:near
extern _ZN23CAEPedSpeechAudioEntity16s_PedSpeechSlotsE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern unk_b61c3c:byte
extern unk_b61c44:byte
extern unk_b61c46:byte
extern unk_b61c48:byte
extern unk_b61c4c:byte
extern unk_b61c4e:byte
extern unk_b61c50:byte
public _ZN23CAEPedSpeechAudioEntity17LoadAndPlaySpeechEj
public loc_4e4868
public loc_4e493f
.text segment byte public use32 'CODE'
_ZN23CAEPedSpeechAudioEntity17LoadAndPlaySpeechEj:
push esi
mov esi, ecx
xor eax, eax
mov ax, word ptr [esi + 0A8h]
movsx ecx, ax
imul ecx, ecx, 01Ch
mov cx, word ptr [ecx + _ZN23CAEPedSpeechAudioEntity16s_PedSpeechSlotsE]
test cx, cx
je short loc_4e4868
cmp cx, 4
jne near ptr loc_4e493f
loc_4e4868:
add eax, 014h
push eax
xor edx, edx
mov dx, word ptr [esi + 0A4h]
xor eax, eax
mov ax, word ptr [esi + 0A6h]
mov ecx, offset AEAudioHardware
push edx
push eax
call near ptr _ZN16CAEAudioHardware9LoadSoundEtts
movsx ecx, word ptr [esi + 0A8h]
imul ecx, ecx, 01Ch
mov word ptr [ecx + _ZN23CAEPedSpeechAudioEntity16s_PedSpeechSlotsE], 1
movsx edx, word ptr [esi + 0A8h]
mov ax, word ptr [esi + 0A6h]
imul edx, edx, 01Ch
mov word ptr [edx + unk_b61c46], ax
movsx ecx, word ptr [esi + 0A8h]
mov dx, word ptr [esi + 0A4h]
imul ecx, ecx, 01Ch
mov word ptr [ecx + unk_b61c44], dx
movsx eax, word ptr [esi + 0A8h]
mov ecx, dword ptr [esp + 8]
imul eax, eax, 01Ch
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [eax + unk_b61c3c], esi
movsx eax, word ptr [esi + 0A8h]
imul eax, eax, 01Ch
add edx, ecx
mov dword ptr [eax + unk_b61c48], edx
movsx ecx, word ptr [esi + 0A8h]
mov dx, word ptr [esi + 092h]
imul ecx, ecx, 01Ch
mov word ptr [ecx + unk_b61c4e], dx
movsx eax, word ptr [esi + 0A8h]
mov cx, word ptr [esi + 0B0h]
imul eax, eax, 01Ch
mov word ptr [eax + unk_b61c4c], cx
movsx edx, word ptr [esi + 0A8h]
mov al, byte ptr [esi + 09Ch]
imul edx, edx, 01Ch
mov byte ptr [edx + unk_b61c50], al
loc_4e493f:
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
