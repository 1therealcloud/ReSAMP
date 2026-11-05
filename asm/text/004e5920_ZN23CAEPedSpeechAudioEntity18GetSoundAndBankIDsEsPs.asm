.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN15CAEAudioUtility22GetRandomNumberInRangeEii:near
extern _ZN23CAEPedSpeechAudioEntity15GetVoiceForMoodEs:near
extern _ZN23CAEPedSpeechAudioEntity16GetCurrentCJMoodEv:near
extern _ZN23CAEPedSpeechAudioEntity16GetNextMoodToUseEs:near
extern _ZN23CAEPedSpeechAudioEntity19IsGlobalContextPainEs:near
extern _ZN23CAEPedSpeechAudioEntity24GetSpecificSpeechContextEss:near
extern emergencyPedVoiceTables:byte
extern gGfdSpeechVoiceLookup:byte
extern gGfdSpeechVoiceToBankLookup:byte
extern gGngSpeechLookup:byte
extern gGngSpeechVoiceToBankLookup:byte
extern gPlySpeechLookup:byte
extern gPlySpeechVoiceToBankLookup:byte
extern pedVoiceTables:byte
extern tableEmergencyPedSoundIDs:byte
extern tablePedSoundIDs:byte
extern unk_8af8a9:byte
extern unk_8ba4d2:byte
extern unk_8bbefa:byte
extern unk_8be622:byte
extern unk_8c42b2:byte
extern unk_8c64ac:byte
extern unk_8c64b8:byte
extern unk_8c64ba:byte
extern unk_b61418:byte
extern unk_b6141a:byte
extern unk_b6166a:byte
public _ZN23CAEPedSpeechAudioEntity18GetSoundAndBankIDsEsPs
public loc_4e598d
public loc_4e59b8
public loc_4e59bc
public loc_4e59c2
public loc_4e59d0
public loc_4e59e3
public loc_4e5a23
public loc_4e5a5d
public loc_4e5a90
public loc_4e5ab6
public loc_4e5ae7
public loc_4e5b25
public loc_4e5b69
public loc_4e5b97
public loc_4e5baa
public loc_4e5bb0
public loc_4e5be0
public loc_4e5bff
public loc_4e5c09
public loc_4e5c0e
public loc_4e5c20
public loc_4e5c40
public loc_4e5c50
public loc_4e5c56
public loc_4e5c5d
public loc_4e5c70
public loc_4e5cbc
.text segment byte public use32 'CODE'
_ZN23CAEPedSpeechAudioEntity18GetSoundAndBankIDsEsPs:
sub esp, 05Ch
push ebx
mov ebx, dword ptr [esp + 064h]
test bx, bx
push ebp
push esi
push edi
mov esi, ecx
jl near ptr loc_4e59c2
cmp bx, 0168h
jge near ptr loc_4e59c2
xor eax, eax
mov ax, word ptr [esi + 092h]
test ax, ax
jl short loc_4e59c2
db 066h,03Dh,06h,00h ; cmp ax, 6
jge short loc_4e59c2
push eax
push ebx
call near ptr _ZN23CAEPedSpeechAudioEntity24GetSpecificSpeechContextEss
mov edi, eax
test di, di
jl short loc_4e59c2
mov eax, dword ptr [esp + 074h]
push ebx
mov ecx, esi
mov word ptr [eax], di
call near ptr _ZN23CAEPedSpeechAudioEntity19IsGlobalContextPainEs
test al, al
je short loc_4e59d0
xor eax, eax
cmp word ptr [esi + 092h], 2
je short loc_4e598d
cmp word ptr [esi + 096h], ax
sete al
inc eax
loc_4e598d:
movsx ecx, ax
mov dx, word ptr [ecx*2 + unk_8c64ac]
movsx eax, di
lea ecx, [ecx + eax*2]
add eax, ecx
shl eax, 2
mov word ptr [esi + 0A6h], dx
mov di, word ptr [eax + unk_8c64b8]
mov ax, word ptr [eax + unk_8c64ba]
loc_4e59b8:
cmp di, -1
loc_4e59bc:
db 0Fh,085h,0A7h,01h,00h,00h ; jne 0x4e5b69
loc_4e59c2:
pop edi
pop esi
pop ebp
db 066h,0Dh,0FFh,0FFh ; or ax, 0xffff
pop ebx
add esp, 05Ch
ret 8
loc_4e59d0:
movsx eax, word ptr [esi + 092h]
cmp eax, 4
ja short loc_4e59c2
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x4e5cbc]
dd offset loc_4e5cbc
loc_4e59e3:
cmp di, 067h
db 07Fh,0D9h ; jg 0x4e59c2
movsx ecx, word ptr [esi + 094h]
mov dx, word ptr [ecx*2 + pedVoiceTables]
movsx eax, di
imul eax, eax, 0D1h
add eax, ecx
shl eax, 1
mov word ptr [esi + 0A6h], dx
movzx di, byte ptr [eax + tablePedSoundIDs]
movzx ax, byte ptr [eax + unk_8af8a9]
cmp di, 0FFh
db 0EBh,099h ; jmp 0x4e59bc
loc_4e5a23:
cmp di, 022h
db 07Fh,099h ; jg 0x4e59c2
movsx ecx, word ptr [esi + 094h]
mov ax, word ptr [ecx*2 + emergencyPedVoiceTables]
mov word ptr [esi + 0A6h], ax
movsx eax, di
imul eax, eax, 02Eh
add eax, ecx
shl eax, 2
mov di, word ptr [eax + tableEmergencyPedSoundIDs]
mov ax, word ptr [eax + unk_8ba4d2]
db 0E9h,05Bh,0FFh,0FFh,0FFh ; jmp 0x4e59b8
loc_4e5a5d:
cmp di, 06Fh
db 0Fh,08Fh,05Bh,0FFh,0FFh,0FFh ; jg 0x4e59c2
call near ptr _ZN23CAEPedSpeechAudioEntity16GetCurrentCJMoodEv
mov ecx, esi
mov ebx, eax
push ebx
call near ptr _ZN23CAEPedSpeechAudioEntity15GetVoiceForMoodEs
cmp bx, 5
je short loc_4e5ab6
movsx ecx, di
lea ebp, [ecx + ecx*4]
shl ebp, 2
jmp short loc_4e5a90
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
mov edi, edi
loc_4e5a90:
movsx ecx, ax
add ecx, ebp
cmp word ptr [ecx*4 + gPlySpeechLookup], -1
jne short loc_4e5ab6
push ebx
mov ecx, esi
call near ptr _ZN23CAEPedSpeechAudioEntity16GetNextMoodToUseEs
mov ebx, eax
push ebx
call near ptr _ZN23CAEPedSpeechAudioEntity15GetVoiceForMoodEs
cmp bx, 5
jne short loc_4e5a90
loc_4e5ab6:
movsx eax, ax
mov dx, word ptr [eax*2 + gPlySpeechVoiceToBankLookup]
movsx ecx, di
lea ecx, [ecx + ecx*4]
lea eax, [eax + ecx*4]
shl eax, 2
mov word ptr [esi + 0A6h], dx
mov di, word ptr [eax + gPlySpeechLookup]
mov ax, word ptr [eax + unk_8bbefa]
db 0E9h,0D1h,0FEh,0FFh,0FFh ; jmp 0x4e59b8
loc_4e5ae7:
cmp di, 070h
db 0Fh,08Fh,0D1h,0FEh,0FFh,0FFh ; jg 0x4e59c2
movsx ecx, word ptr [esi + 094h]
mov dx, word ptr [ecx*2 + gGngSpeechVoiceToBankLookup]
movsx eax, di
imul eax, eax, 034h
add eax, ecx
shl eax, 2
mov word ptr [esi + 0A6h], dx
mov di, word ptr [eax + gGngSpeechLookup]
mov ax, word ptr [eax + unk_8be622]
db 0E9h,093h,0FEh,0FFh,0FFh ; jmp 0x4e59b8
loc_4e5b25:
cmp di, 078h
db 0Fh,08Fh,093h,0FEh,0FFh,0FFh ; jg 0x4e59c2
movsx eax, word ptr [esi + 094h]
mov cx, word ptr [eax*2 + gGfdSpeechVoiceToBankLookup]
mov word ptr [esi + 0A6h], cx
movsx ecx, di
lea edx, [ecx + ecx*8]
lea eax, [eax + edx*2]
shl eax, 2
mov di, word ptr [eax + gGfdSpeechVoiceLookup]
cmp di, -1
mov ax, word ptr [eax + unk_8c42b2]
db 0Fh,084h,059h,0FEh,0FFh,0FFh ; je 0x4e59c2
loc_4e5b69:
movsx ecx, di
movsx ebx, ax
sub ebx, ecx
push ebx
push 0
mov dword ptr [esp + 020h], ecx
call near ptr _ZN15CAEAudioUtility22GetRandomNumberInRangeEii
lea ecx, [ebx + 1]
add esp, 8
cmp ecx, 014h
mov dword ptr [esp + 014h], eax
mov dword ptr [esp + 010h], ecx
mov ebx, ecx
jl short loc_4e5b97
mov ebx, 014h
loc_4e5b97:
xor eax, eax
xor edx, edx
test bx, bx
mov dword ptr [esp + 074h], ebx
mov dword ptr [esp + 070h], eax
jle short loc_4e5c20
jmp short loc_4e5bb0
loc_4e5baa:
mov ecx, dword ptr [esp + 010h]
mov edi, edi
loc_4e5bb0:
cmp dx, 096h
je short loc_4e5c20
movsx ebx, ax
movsx eax, word ptr [esp + 014h]
add eax, ebx
cdq
idiv ecx
lea eax, [edx + edi*1]
mov word ptr [esi + 0A4h], ax
mov word ptr [esp + ebx*4 + 01Ch], ax
xor edx, edx
jmp short loc_4e5be0
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
mov edi, edi
loc_4e5be0:
movsx ecx, dx
shl ecx, 2
cmp ax, word ptr [ecx + unk_b61418]
jne short loc_4e5bff
mov bp, word ptr [esi + 0A6h]
cmp bp, word ptr [ecx + unk_b6141a]
je short loc_4e5c09
loc_4e5bff:
inc edx
cmp dx, 096h
jl short loc_4e5be0
jmp short loc_4e5c0e
loc_4e5c09:
mov word ptr [esp + ebx*4 + 01Eh], dx
loc_4e5c0e:
mov eax, dword ptr [esp + 070h]
mov ebx, dword ptr [esp + 074h]
inc eax
cmp ax, bx
mov dword ptr [esp + 070h], eax
jl short loc_4e5baa
loc_4e5c20:
cmp ax, bx
jne short loc_4e5c5d
cmp dx, 096h
je short loc_4e5c5d
mov edi, dword ptr [esp + 01Ch]
xor edx, edx
test bx, bx
jle short loc_4e5c56
lea eax, [esp + 01Eh]
movzx ebx, bx
mov edi, edi
loc_4e5c40:
xor ecx, ecx
mov cx, word ptr [eax]
cmp cx, dx
jle short loc_4e5c50
mov di, word ptr [eax - 2]
mov edx, ecx
loc_4e5c50:
add eax, 4
dec ebx
jne short loc_4e5c40
loc_4e5c56:
mov word ptr [esi + 0A4h], di
loc_4e5c5d:
mov eax, offset unk_b6166a
mov ecx, 095h
jmp short loc_4e5c70
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_4e5c70:
mov dx, word ptr [eax - 2]
mov word ptr [eax + 2], dx
mov dx, word ptr [eax]
mov word ptr [eax + 4], dx
sub eax, 4
dec ecx
jne short loc_4e5c70
mov ax, word ptr [esi + 0A4h]
mov word ptr ds:[unk_b61418], ax
mov cx, word ptr [esi + 0A6h]
mov word ptr ds:[unk_b6141a], cx
mov ecx, dword ptr [esp + 018h]
xor eax, eax
mov ax, word ptr [esi + 0A4h]
pop edi
pop esi
pop ebp
pop ebx
sub eax, ecx
add esp, 05Ch
ret 8
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_4e5cbc:
dd offset loc_4e59e3
dd offset loc_4e5a23
dd offset loc_4e5a5d
dd offset loc_4e5ae7
dd offset loc_4e5b25
.text ends
end
