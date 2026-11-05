.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AudioEngine:byte
extern _ZN12CAudioEngine24ReportFrontendAudioEventEiff:near
extern _ZN15CAEAudioUtility22GetRandomNumberInRangeEii:near
extern _ZN6CClock17ms_nGameClockDaysE:byte
extern _ZN6CClock18ms_nGameClockHoursE:byte
extern _ZN6CTimer11m_CodePauseE:byte
extern _ZN6CTimer11m_UserPauseE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN6CTimer31m_snTimeInMillisecondsPauseModeE:byte
extern unk_8cad50:byte
public _ZN20CAERadioTrackManager9StopRadioEP21tVehicleAudioSettingsh
public loc_4e9840
public loc_4e9852
public loc_4e985a
public loc_4e9861
public loc_4e999f
public loc_4e99b4
public loc_4e99e9
public loc_4e9a33
public loc_4e9a53
public loc_4e9a64
public loc_4e9b2c
public loc_4e9bb5
public loc_4e9c49
public loc_4e9c9f
public loc_4e9cb8
public loc_4e9cc6
public loc_4e9d04
public loc_4e9d2b
public loc_4e9d4f
public loc_4e9d72
public loc_4e9d84
public loc_4e9d8c
.text segment byte public use32 'CODE'
_ZN20CAERadioTrackManager9StopRadioEP21tVehicleAudioSettingsh:
push ebx
push ebp
push esi
mov esi, ecx
mov eax, dword ptr [esi + 068h]
xor ebp, ebp
or ebx, 0FFFFFFFFh
cmp eax, ebp
push edi
je short loc_4e9840
cmp eax, 1
je short loc_4e9840
cmp eax, 2
db 0Fh,085h,05Fh,04h,00h,00h ; jne 0x4e9c9f
loc_4e9840:
mov al, byte ptr ds:[_ZN6CTimer11m_UserPauseE]
test al, al
jne short loc_4e9852
mov al, byte ptr ds:[_ZN6CTimer11m_CodePauseE]
test al, al
je short loc_4e985a
loc_4e9852:
mov al, byte ptr [esp + 018h]
test al, al
je short loc_4e9861
loc_4e985a:
mov dword ptr [esi + 068h], 3
loc_4e9861:
movsx eax, byte ptr [esi + 0E9h]
imul eax, eax, 02Ch
mov dword ptr [eax + esi*1 + 0100h], ebp
movsx ecx, byte ptr [esi + 0E9h]
imul ecx, ecx, 02Ch
mov dword ptr [ecx + esi*1 + 0114h], ebx
movsx edx, byte ptr [esi + 0E9h]
imul edx, edx, 02Ch
mov dword ptr [edx + esi*1 + 0118h], ebx
movsx eax, byte ptr [esi + 0E9h]
imul eax, eax, 02Ch
mov byte ptr [eax + esi*1 + 0124h], 6
movsx ecx, byte ptr [esi + 0E9h]
imul ecx, ecx, 02Ch
mov dword ptr [ecx + esi*1 + 0104h], ebp
movsx edx, byte ptr [esi + 0E9h]
imul edx, edx, 02Ch
mov dword ptr [edx + esi*1 + 0114h], ebx
movsx eax, byte ptr [esi + 0E9h]
imul eax, eax, 02Ch
mov dword ptr [eax + esi*1 + 011Ch], ebx
movsx ecx, byte ptr [esi + 0E9h]
imul ecx, ecx, 02Ch
mov byte ptr [ecx + esi*1 + 0125h], 6
movsx edx, byte ptr [esi + 0E9h]
add edx, 6
imul edx, edx, 02Ch
mov dword ptr [edx + esi*1], ebp
movsx eax, byte ptr [esi + 0E9h]
imul eax, eax, 02Ch
mov dword ptr [eax + esi*1 + 0114h], ebx
movsx ecx, byte ptr [esi + 0E9h]
imul ecx, ecx, 02Ch
mov dword ptr [ecx + esi*1 + 0120h], ebx
movsx edx, byte ptr [esi + 0E9h]
imul edx, edx, 02Ch
mov byte ptr [edx + esi*1 + 0126h], 6
movsx eax, byte ptr [esi + 0E9h]
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
imul eax, eax, 02Ch
mov dword ptr [eax + esi*1 + 0110h], ecx
movsx edx, byte ptr [esi + 0E9h]
mov al, byte ptr ds:[_ZN6CClock17ms_nGameClockDaysE]
imul edx, edx, 02Ch
mov byte ptr [edx + esi*1 + 0127h], al
movsx ecx, byte ptr [esi + 0E9h]
mov dl, byte ptr ds:[_ZN6CClock18ms_nGameClockHoursE]
imul ecx, ecx, 02Ch
mov byte ptr [ecx + esi*1 + 0128h], dl
mov al, byte ptr [esi + 0E9h]
movsx ecx, al
mov edx, ecx
imul edx, edx, 02Ch
mov edx, dword ptr [edx + esi*1 + 010Ch]
cmp edx, ebp
jl short loc_4e999f
test al, al
je short loc_4e999f
cmp al, 0Dh
je short loc_4e999f
mov eax, dword ptr ds:[_ZN6CTimer31m_snTimeInMillisecondsPauseModeE]
sub eax, edx
add dword ptr [esi + ecx*4 + 018h], eax
loc_4e999f:
mov al, byte ptr [esi + 0E9h]
cmp al, 0Dh
jne short loc_4e99b4
mov dword ptr [esi + 033Ch], ebp
db 0E9h,0EBh,02h,00h,00h ; jmp 0x4e9c9f
loc_4e99b4:
mov ecx, dword ptr [esi + 0E4h]
mov edi, dword ptr [esi + 0E0h]
movsx edx, al
imul edx, edx, 02Ch
sub ecx, edi
sub ecx, 064h
mov dword ptr [edx + esi*1 + 0100h], ecx
movsx eax, byte ptr [esi + 0F5h]
cmp eax, 7
db 0Fh,087h,0BDh,02h,00h,00h ; ja 0x4e9c9f
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x4e9d8c]
dd offset loc_4e9d8c
loc_4e99e9:
movsx eax, byte ptr [esi + 0E9h]
mov ecx, dword ptr [esi + 0E0h]
imul eax, eax, 02Ch
mov dword ptr [eax + esi*1 + 0114h], ecx
movsx edx, byte ptr [esi + 0E9h]
mov eax, dword ptr [esi + 0D8h]
imul edx, edx, 02Ch
mov dword ptr [edx + esi*1 + 0118h], eax
movsx ecx, byte ptr [esi + 0E9h]
mov dl, byte ptr [esi + 0F5h]
imul ecx, ecx, 02Ch
mov byte ptr [ecx + esi*1 + 0124h], dl
jmp near ptr loc_4e9c9f
loc_4e9a33:
mov al, byte ptr [esi + 0E9h]
cmp al, 0Bh
jne short loc_4e9a53
movsx eax, byte ptr [esi + 0F7h]
mov ecx, dword ptr [eax*4 + unk_8cad50]
mov dword ptr [esi + 02E8h], ecx
jmp short loc_4e9a64
loc_4e9a53:
movsx edx, al
imul edx, edx, 02Ch
mov dword ptr [edx + esi*1 + 0104h], 0249F0h
loc_4e9a64:
movsx eax, byte ptr [esi + 0E9h]
add eax, 6
imul eax, eax, 02Ch
mov dword ptr [eax + esi*1], 01388h
movsx ecx, byte ptr [esi + 0E9h]
mov edx, dword ptr [esi + 0E0h]
imul ecx, ecx, 02Ch
mov dword ptr [ecx + esi*1 + 0114h], edx
mov eax, dword ptr [esi + 0D8h]
mov ecx, dword ptr [esi + 0C4h]
cmp ecx, eax
jne near ptr loc_4e9b2c
movsx eax, byte ptr [esi + 0E9h]
imul eax, eax, 02Ch
mov dword ptr [eax + esi*1 + 0118h], ecx
movsx edx, byte ptr [esi + 0E9h]
mov al, byte ptr [esi + 0F0h]
imul edx, edx, 02Ch
mov byte ptr [edx + esi*1 + 0124h], al
movsx ecx, byte ptr [esi + 0E9h]
mov edx, dword ptr [esi + 0C8h]
imul ecx, ecx, 02Ch
mov dword ptr [ecx + esi*1 + 011Ch], edx
movsx eax, byte ptr [esi + 0E9h]
mov cl, byte ptr [esi + 0F1h]
imul eax, eax, 02Ch
mov byte ptr [eax + esi*1 + 0125h], cl
movsx edx, byte ptr [esi + 0E9h]
mov eax, dword ptr [esi + 0CCh]
imul edx, edx, 02Ch
mov dword ptr [edx + esi*1 + 0120h], eax
movsx ecx, byte ptr [esi + 0E9h]
mov dl, byte ptr [esi + 0F2h]
imul ecx, ecx, 02Ch
mov byte ptr [ecx + esi*1 + 0126h], dl
jmp near ptr loc_4e9c9f
loc_4e9b2c:
movsx ecx, byte ptr [esi + 0E9h]
imul ecx, ecx, 02Ch
mov dword ptr [ecx + esi*1 + 0118h], eax
movsx edx, byte ptr [esi + 0E9h]
mov al, byte ptr [esi + 0F5h]
imul edx, edx, 02Ch
mov byte ptr [edx + esi*1 + 0124h], al
movsx ecx, byte ptr [esi + 0E9h]
mov edx, dword ptr [esi + 0C4h]
imul ecx, ecx, 02Ch
mov dword ptr [ecx + esi*1 + 011Ch], edx
movsx eax, byte ptr [esi + 0E9h]
mov cl, byte ptr [esi + 0F0h]
imul eax, eax, 02Ch
mov byte ptr [eax + esi*1 + 0125h], cl
movsx edx, byte ptr [esi + 0E9h]
mov eax, dword ptr [esi + 0C8h]
imul edx, edx, 02Ch
mov dword ptr [edx + esi*1 + 0120h], eax
movsx ecx, byte ptr [esi + 0E9h]
mov dl, byte ptr [esi + 0F1h]
imul ecx, ecx, 02Ch
mov byte ptr [ecx + esi*1 + 0126h], dl
jmp near ptr loc_4e9c9f
loc_4e9bb5:
movsx eax, byte ptr [esi + 0E9h]
imul eax, eax, 02Ch
mov dword ptr [eax + esi*1 + 0104h], 01388h
movsx ecx, byte ptr [esi + 0E9h]
mov edx, dword ptr [esi + 0E0h]
imul ecx, ecx, 02Ch
mov dword ptr [ecx + esi*1 + 0114h], edx
mov eax, dword ptr [esi + 0D8h]
mov ecx, dword ptr [esi + 0C4h]
cmp ecx, eax
jne short loc_4e9c49
movsx eax, byte ptr [esi + 0E9h]
imul eax, eax, 02Ch
mov dword ptr [eax + esi*1 + 0118h], ecx
movsx edx, byte ptr [esi + 0E9h]
mov al, byte ptr [esi + 0F0h]
imul edx, edx, 02Ch
mov byte ptr [edx + esi*1 + 0124h], al
movsx ecx, byte ptr [esi + 0E9h]
mov edx, dword ptr [esi + 0C8h]
imul ecx, ecx, 02Ch
mov dword ptr [ecx + esi*1 + 011Ch], edx
movsx eax, byte ptr [esi + 0E9h]
mov cl, byte ptr [esi + 0F1h]
imul eax, eax, 02Ch
mov byte ptr [eax + esi*1 + 0125h], cl
jmp short loc_4e9c9f
loc_4e9c49:
movsx edx, byte ptr [esi + 0E9h]
imul edx, edx, 02Ch
mov dword ptr [edx + esi*1 + 0118h], eax
movsx eax, byte ptr [esi + 0E9h]
mov cl, byte ptr [esi + 0F5h]
imul eax, eax, 02Ch
mov byte ptr [eax + esi*1 + 0124h], cl
movsx edx, byte ptr [esi + 0E9h]
mov eax, dword ptr [esi + 0C4h]
imul edx, edx, 02Ch
mov dword ptr [edx + esi*1 + 011Ch], eax
movsx ecx, byte ptr [esi + 0E9h]
mov dl, byte ptr [esi + 0F0h]
imul ecx, ecx, 02Ch
mov byte ptr [ecx + esi*1 + 0125h], dl
loc_4e9c9f:
mov byte ptr [esi], 0
mov byte ptr [esi + 3], 0
mov al, byte ptr ds:[_ZN6CTimer11m_UserPauseE]
test al, al
jne short loc_4e9cb8
mov al, byte ptr ds:[_ZN6CTimer11m_CodePauseE]
test al, al
je short loc_4e9cc6
loc_4e9cb8:
mov al, byte ptr [esp + 018h]
test al, al
jne short loc_4e9cc6
mov dword ptr [esi + 078h], ebx
mov dword ptr [esi + 05Ch], ebp
loc_4e9cc6:
mov edi, dword ptr [esp + 014h]
cmp edi, ebp
je near ptr loc_4e9d72
push 03F800000h
push ebp
push 023h
mov ecx, offset AudioEngine
mov dword ptr [esi + 06Ch], ebp
mov dword ptr [esi + 070h], ebp
mov dword ptr [esi + 07Ch], ebx
mov byte ptr [esi + 1], 0
mov byte ptr [esi + 6], 0
call near ptr _ZN12CAudioEngine24ReportFrontendAudioEventEiff
cmp byte ptr [esi + 0E9h], bl
jne short loc_4e9d04
mov byte ptr [esi + 0E9h], 0Dh
loc_4e9d04:
mov al, byte ptr [esi + 0E9h]
mov byte ptr [edi + 01Ah], al
mov cl, byte ptr [esi + 0EAh]
mov byte ptr [edi + 6], cl
cmp dword ptr [esi + 068h], 7
jne short loc_4e9d2b
cmp byte ptr [esi], 0
jne short loc_4e9d2b
cmp dword ptr [esi + 06Ch], ebp
jne short loc_4e9d2b
cmp dword ptr [esi + 070h], ebp
je short loc_4e9d4f
loc_4e9d2b:
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 058h], edx
mov al, byte ptr ds:[_ZN6CClock17ms_nGameClockDaysE]
movsx edx, byte ptr [esi + 0E9h]
mov byte ptr [esi + 016h], al
mov cl, byte ptr ds:[_ZN6CClock18ms_nGameClockHoursE]
mov byte ptr [esi + 017h], cl
mov dword ptr [esi + 074h], edx
loc_4e9d4f:
mov al, byte ptr [esi + 0E9h]
test al, al
jne short loc_4e9d84
push 0Dh
push 1
call near ptr _ZN15CAEAudioUtility22GetRandomNumberInRangeEii
add esp, 8
pop edi
mov byte ptr [esi + 0E9h], al
pop esi
pop ebp
pop ebx
ret 8
loc_4e9d72:
mov al, byte ptr [esp + 018h]
test al, al
je short loc_4e9d84
mov dword ptr [esi + 06Ch], ebp
mov dword ptr [esi + 070h], ebp
mov byte ptr [esi + 6], 0
loc_4e9d84:
pop edi
pop esi
pop ebp
pop ebx
ret 8
nop
loc_4e9d8c:
dd offset loc_4e99e9
dd offset loc_4e99e9
dd offset loc_4e99e9
dd offset loc_4e9a33
dd offset loc_4e9bb5
dd offset loc_4e99e9
dd offset loc_4e9c9f
dd offset loc_4e9bb5
nop
nop
nop
nop
.text ends
end
