.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AudioEngine:byte
extern _ZN12CAudioEngine24ReportFrontendAudioEventEiff:near
extern _ZN20CAERadioTrackManager10StartRadioEaafh:near
extern _ZN6CClock17ms_nGameClockDaysE:byte
extern _ZN6CClock18ms_nGameClockHoursE:byte
extern _ZN6CClock19ms_nGameClockMonthsE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN7CReplay4ModeE:byte
extern daysInMonth:byte
public _ZN20CAERadioTrackManager10StartRadioEP21tVehicleAudioSettings
public loc_4eb586
public loc_4eb5f8
public loc_4eb604
public loc_4eb639
public loc_4eb640
public loc_4eb652
public loc_4eb653
.text segment byte public use32 'CODE'
_ZN20CAERadioTrackManager10StartRadioEP21tVehicleAudioSettings:
cmp byte ptr ds:[_ZN7CReplay4ModeE], 1
push esi
mov esi, ecx
je near ptr loc_4eb653
push edi
mov edi, dword ptr [esp + 0Ch]
mov al, byte ptr [edi + 01Bh]
cmp al, 3
jne short loc_4eb586
mov eax, dword ptr [edi + 8]
xor ecx, ecx
mov cl, byte ptr [edi + 6]
push 0
push eax
push ecx
push 0
mov ecx, esi
call near ptr _ZN20CAERadioTrackManager10StartRadioEaafh
pop edi
pop esi
ret 4
loc_4eb586:
test al, al
jne near ptr loc_4eb652
mov al, byte ptr [esi + 7]
test al, al
je near ptr loc_4eb639
mov eax, dword ptr [esi + 074h]
test eax, eax
jl near ptr loc_4eb639
movsx edx, byte ptr [edi + 01Ah]
cmp eax, edx
je near ptr loc_4eb639
cmp eax, 0Dh
je near ptr loc_4eb639
test eax, eax
je short loc_4eb639
mov eax, dword ptr [esi + 058h]
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add eax, 0EA60h
cmp ecx, eax
ja short loc_4eb639
mov dl, byte ptr [esi + 017h]
test dl, dl
jl short loc_4eb639
mov al, byte ptr [esi + 016h]
test al, al
jl short loc_4eb639
movsx ecx, al
movzx eax, byte ptr ds:[_ZN6CClock17ms_nGameClockDaysE]
sub eax, ecx
jns short loc_4eb604
mov cl, byte ptr ds:[_ZN6CClock19ms_nGameClockMonthsE]
dec cl
jns short loc_4eb5f8
add cl, 0Ch
loc_4eb5f8:
movsx ecx, cl
movzx ecx, byte ptr [ecx + daysInMonth]
add eax, ecx
loc_4eb604:
lea eax, [eax + eax*2]
movsx ecx, dl
movzx edx, byte ptr ds:[_ZN6CClock18ms_nGameClockHoursE]
shl eax, 3
sub eax, ecx
add eax, edx
cmp eax, 5
jg short loc_4eb639
push 03F800000h
push 0
push 022h
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine24ReportFrontendAudioEventEiff
xor ecx, ecx
xor edx, edx
mov dl, byte ptr [esi + 074h]
jmp short loc_4eb640
loc_4eb639:
xor ecx, ecx
xor edx, edx
mov dl, byte ptr [edi + 01Ah]
loc_4eb640:
mov cl, byte ptr [edi + 6]
mov eax, dword ptr [edi + 8]
push 0
push eax
push ecx
push edx
mov ecx, esi
call near ptr _ZN20CAERadioTrackManager10StartRadioEaafh
loc_4eb652:
pop edi
loc_4eb653:
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
