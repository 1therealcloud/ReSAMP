.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AudioEngine:byte
extern _ZN12CAudioEngine24ReportFrontendAudioEventEiff:near
extern _ZN12CAudioEngine9StopRadioEP21tVehicleAudioSettingsh:near
extern _ZN20CAERadioTrackManager10StartRadioEaafh:near
extern _ZN6CTimer31m_snTimeInMillisecondsPauseModeE:byte
public sub_4eb890
public loc_4eb8c6
public loc_4eb918
public loc_4eb93d
public loc_4eb946
public loc_4eb991
.text segment byte public use32 'CODE'
sub_4eb890:
push esi
mov esi, ecx
mov cl, byte ptr [esi + 0E9h]
test cl, cl
jne short loc_4eb8c6
cmp dword ptr [esi + 068h], 7
jne near ptr loc_4eb991
cmp byte ptr [esi], 0
jne near ptr loc_4eb991
mov eax, dword ptr [esi + 06Ch]
test eax, eax
jne near ptr loc_4eb991
mov eax, dword ptr [esi + 070h]
test eax, eax
jne near ptr loc_4eb991
loc_4eb8c6:
mov eax, dword ptr [esi + 078h]
cmp eax, 0Dh
jne short loc_4eb918
push 03F800000h
push 0
push 026h
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine24ReportFrontendAudioEventEiff
push 03F800000h
push 0
push 023h
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine24ReportFrontendAudioEventEiff
mov eax, dword ptr [esi + 0ECh]
xor ecx, ecx
mov cl, byte ptr [esi + 0EAh]
push 0
push eax
push ecx
push 0Dh
mov ecx, esi
call near ptr _ZN20CAERadioTrackManager10StartRadioEaafh
mov dword ptr [esi + 078h], 0FFFFFFFFh
pop esi
ret
loc_4eb918:
test eax, eax
jl short loc_4eb991
cmp cl, 0Dh
mov ecx, offset AudioEngine
jne short loc_4eb93d
push 03F800000h
push 0
push 025h
call near ptr _ZN12CAudioEngine24ReportFrontendAudioEventEiff
mov byte ptr [esi + 0E9h], 0FFh
jmp short loc_4eb946
loc_4eb93d:
push 1
push 0
call near ptr _ZN12CAudioEngine9StopRadioEP21tVehicleAudioSettingsh
loc_4eb946:
push 03F800000h
push 0
push 022h
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine24ReportFrontendAudioEventEiff
mov edx, dword ptr [esi + 05Ch]
mov eax, dword ptr ds:[_ZN6CTimer31m_snTimeInMillisecondsPauseModeE]
add edx, 02BCh
cmp eax, edx
jbe short loc_4eb991
mov eax, dword ptr [esi + 0ECh]
xor ecx, ecx
mov cl, byte ptr [esi + 0EAh]
xor edx, edx
mov dl, byte ptr [esi + 078h]
push 0
push eax
push ecx
mov ecx, esi
push edx
call near ptr _ZN20CAERadioTrackManager10StartRadioEaafh
mov dword ptr [esi + 078h], 0FFFFFFFFh
loc_4eb991:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
