.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN23CAEPedSpeechAudioEntity24GetSpecificSpeechContextEss:near
extern gGngSpeechLookup:byte
extern gPlySpeechLookup:byte
extern tableEmergencyPedSoundIDs:byte
extern tablePedSoundIDs:byte
public _ZN23CAEPedSpeechAudioEntity22CanPedSayGlobalContextEs
public loc_4e5743
public loc_4e576e
public loc_4e5788
public loc_4e578a
public loc_4e5791
public loc_4e57ab
public loc_4e57c6
public loc_4e57e0
public loc_4e57e8
.text segment byte public use32 'CODE'
_ZN23CAEPedSpeechAudioEntity22CanPedSayGlobalContextEs:
push esi
mov esi, ecx
mov al, byte ptr [esi + 090h]
test al, al
jne short loc_4e5743
xor al, al
pop esi
ret 4
loc_4e5743:
mov eax, dword ptr [esp + 8]
push edi
xor edi, edi
mov di, word ptr [esi + 092h]
mov ecx, esi
push edi
push eax
call near ptr _ZN23CAEPedSpeechAudioEntity24GetSpecificSpeechContextEss
test ax, ax
db 07Ch,02Bh ; jl 0x4e578a
movsx ecx, di
cmp ecx, 4
db 077h,023h ; ja 0x4e578a
db 0FFh,024h,08Dh,0E8h,057h,04Eh,00h ; jmp dword ptr [ecx*4 + 0x4e57e8]
loc_4e576e:
movsx edx, word ptr [esi + 094h]
movsx ecx, ax
imul ecx, ecx, 0D1h
add ecx, edx
cmp byte ptr [ecx*2 + tablePedSoundIDs], 0FFh
loc_4e5788:
jne short loc_4e57e0
loc_4e578a:
pop edi
xor al, al
pop esi
ret 4
loc_4e5791:
movsx ecx, word ptr [esi + 094h]
movsx edx, ax
imul edx, edx, 02Eh
add ecx, edx
cmp word ptr [ecx*4 + tableEmergencyPedSoundIDs], -1
jmp short loc_4e5788
loc_4e57ab:
movsx ecx, word ptr [esi + 094h]
movsx eax, ax
lea edx, [eax + eax*4]
lea eax, [ecx + edx*4]
cmp word ptr [eax*4 + gPlySpeechLookup], -1
jmp short loc_4e5788
loc_4e57c6:
movsx ecx, word ptr [esi + 094h]
movsx edx, ax
imul edx, edx, 034h
add ecx, edx
cmp word ptr [ecx*4 + gGngSpeechLookup], -1
je short loc_4e578a
loc_4e57e0:
pop edi
mov al, 1
pop esi
ret 4
db 090h
loc_4e57e8:
dd offset loc_4e576e
db 091h,057h,04Eh,00h,0ABh,057h,04Eh,00h,0C6h,057h,04Eh,00h,08Ah,057h,04Eh,00h
db 090h,090h,090h,090h
.text ends
end
