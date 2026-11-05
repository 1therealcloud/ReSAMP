.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AudioEngine:byte
extern _ZN12CAudioEngine17StopAmbienceTrackEh:near
extern _ZN12CAudioEngine21IsAmbienceTrackActiveEv:near
extern _ZN12CAudioEngine24ReportFrontendAudioEventEiff:near
extern _ZN12CAudioEngine30DoesAmbienceTrackOverrideRadioEv:near
extern _ZN15CAEAudioUtility22GetRandomNumberInRangeEii:near
extern _ZN20CAERadioTrackManager22ChooseTracksForStationEa:near
extern _ZN6CTimer11m_CodePauseE:byte
extern _ZN6CTimer11m_UserPauseE:byte
extern _ZN6CTimer31m_snTimeInMillisecondsPauseModeE:byte
extern sub_4eac30:near
public _ZN20CAERadioTrackManager10StartRadioEaafh
public loc_4eb3d3
public loc_4eb3e5
public loc_4eb402
public loc_4eb422
public loc_4eb46d
public loc_4eb479
public loc_4eb4b0
public loc_4eb4c5
public loc_4eb4eb
public loc_4eb510
public loc_4eb524
public loc_4eb52b
.text segment byte public use32 'CODE'
_ZN20CAERadioTrackManager10StartRadioEaafh:
push ebx
mov bl, byte ptr [esp + 8]
cmp bl, 0Eh
push esi
mov esi, ecx
jl short loc_4eb3d3
mov bl, 0Dh
mov byte ptr [esp + 0Ch], bl
loc_4eb3d3:
mov al, byte ptr ds:[_ZN6CTimer11m_UserPauseE]
test al, al
jne short loc_4eb3e5
mov al, byte ptr ds:[_ZN6CTimer11m_CodePauseE]
test al, al
je short loc_4eb422
loc_4eb3e5:
cmp dword ptr [esi + 068h], 7
mov byte ptr [esi + 3], 1
jne short loc_4eb402
cmp byte ptr [esi], 0
jne short loc_4eb402
mov eax, dword ptr [esi + 06Ch]
test eax, eax
jne short loc_4eb402
mov eax, dword ptr [esi + 070h]
test eax, eax
je short loc_4eb422
loc_4eb402:
cmp bl, byte ptr [esi + 0E9h]
jne short loc_4eb422
mov ecx, dword ptr ds:[_ZN6CTimer31m_snTimeInMillisecondsPauseModeE]
movsx eax, bl
imul eax, eax, 02Ch
mov dword ptr [eax + esi*1 + 010Ch], ecx
pop esi
pop ebx
ret 010h
loc_4eb422:
cmp bl, 0Dh
je short loc_4eb479
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine21IsAmbienceTrackActiveEv
test al, al
je short loc_4eb479
mov al, byte ptr ds:[_ZN6CTimer11m_UserPauseE]
test al, al
jne short loc_4eb46d
mov al, byte ptr ds:[_ZN6CTimer11m_CodePauseE]
test al, al
jne short loc_4eb46d
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine30DoesAmbienceTrackOverrideRadioEv
test al, al
je short loc_4eb46d
push 03F800000h
push 0
push 023h
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine24ReportFrontendAudioEventEiff
pop esi
pop ebx
ret 010h
loc_4eb46d:
push 0
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine17StopAmbienceTrackEh
loc_4eb479:
cmp bl, 0Dh
mov dl, byte ptr [esp + 010h]
mov eax, dword ptr [esp + 014h]
mov byte ptr [esi + 0ADh], bl
mov byte ptr [esi + 0AEh], dl
mov dword ptr [esi + 0B0h], eax
jne short loc_4eb4c5
lea eax, [esi + 0BBh]
lea ecx, [esi + 088h]
mov edx, 5
mov bl, 6
jmp short loc_4eb4b0
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_4eb4b0:
mov dword ptr [ecx], 0FFFFFFFFh
add ecx, 4
mov byte ptr [eax - 7], bl
mov byte ptr [eax], 0FFh
inc eax
dec edx
jne short loc_4eb4b0
jmp short loc_4eb510
loc_4eb4c5:
movsx ecx, bl
imul ecx, ecx, 02Ch
mov eax, dword ptr [ecx + esi*1 + 0110h]
test eax, eax
jl short loc_4eb4eb
mov edx, dword ptr [esp + 018h]
mov eax, dword ptr [esp + 0Ch]
push edx
push eax
mov ecx, esi
call near ptr sub_4eac30
test al, al
jne short loc_4eb510
loc_4eb4eb:
xor ecx, ecx
mov cl, byte ptr [esi + 0ADh]
push ecx
mov ecx, esi
call near ptr _ZN20CAERadioTrackManager22ChooseTracksForStationEa
push 0493E0h
push 0
call near ptr _ZN15CAEAudioUtility22GetRandomNumberInRangeEii
add esp, 8
mov dword ptr [esi + 0A4h], eax
loc_4eb510:
mov eax, dword ptr [esi + 068h]
test eax, eax
mov byte ptr [esi], 1
je short loc_4eb524
cmp eax, 1
je short loc_4eb524
cmp eax, 2
jne short loc_4eb52b
loc_4eb524:
mov dword ptr [esi + 068h], 3
loc_4eb52b:
movsx edx, byte ptr [esi + 0ADh]
imul edx, edx, 02Ch
mov dword ptr [edx + esi*1 + 010Ch], 0FFFFFFFFh
pop esi
pop ebx
ret 010h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
