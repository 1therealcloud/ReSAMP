.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AudioEngine:byte
extern _ZN12CAudioEngine22GetCutsceneTrackStatusEv:near
extern _ZN12CAudioEngine24ReportFrontendAudioEventEiff:near
extern _ZN20CAERadioTrackManager10StartRadioEaafh:near
extern _ZN20CAERadioTrackManager9StopRadioEP21tVehicleAudioSettingsh:near
extern _ZN21CAEVehicleAudioEntity43StaticGetPlayerVehicleAudioSettingsForRadioEv:near
extern _ZN4CPad21ChangeStationUpJustUpEv:near
extern _ZN4CPad23ChangeStationDownJustUpEv:near
extern _ZN4CPad6GetPadEi:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN7CReplay4ModeE:byte
extern unk_858c20:byte
extern unk_b6b976:byte
extern unk_b6f14c:byte
public _ZN20CAERadioTrackManager21CheckForStationRetuneEv
public loc_4eb6a7
public loc_4eb6d9
public loc_4eb71f
public loc_4eb748
public loc_4eb76f
public loc_4eb775
public loc_4eb783
public loc_4eb798
public loc_4eb79e
public loc_4eb7a2
public loc_4eb7b7
public loc_4eb7db
public loc_4eb7e4
public loc_4eb819
public loc_4eb831
public loc_4eb85e
public loc_4eb881
public loc_4eb883
.text segment byte public use32 'CODE'
_ZN20CAERadioTrackManager21CheckForStationRetuneEv:
push ecx
push esi
mov esi, ecx
mov cl, byte ptr [esi + 0E9h]
test cl, cl
je near ptr loc_4eb883
mov eax, dword ptr [esi + 068h]
push ebx
push edi
xor edi, edi
cmp eax, edi
mov byte ptr [esi + 6], 0
mov ebx, 1
je short loc_4eb6a7
cmp eax, ebx
je short loc_4eb6a7
cmp eax, 2
je short loc_4eb6a7
cmp byte ptr [esi], 0
jne short loc_4eb6a7
cmp dword ptr [esi + 06Ch], edi
jne short loc_4eb6a7
cmp dword ptr [esi + 070h], edi
jne short loc_4eb6a7
cmp cl, 0Dh
jne near ptr loc_4eb775
loc_4eb6a7:
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine22GetCutsceneTrackStatusEv
test al, al
jne near ptr loc_4eb775
call near ptr _ZN21CAEVehicleAudioEntity43StaticGetPlayerVehicleAudioSettingsForRadioEv
cmp eax, edi
je near ptr loc_4eb775
mov al, byte ptr [eax + 01Bh]
test al, al
je short loc_4eb6d9
cmp al, 3
je short loc_4eb6d9
cmp al, 2
jne near ptr loc_4eb775
loc_4eb6d9:
cmp byte ptr ds:[_ZN7CReplay4ModeE], bl
je near ptr loc_4eb775
call near ptr _ZN21CAEVehicleAudioEntity43StaticGetPlayerVehicleAudioSettingsForRadioEv
mov cl, byte ptr [eax + 01Bh]
test cl, cl
jne near ptr loc_4eb881
mov eax, dword ptr [esi + 07Ch]
cmp eax, edi
jl short loc_4eb71f
movsx edx, byte ptr [esi + 0ADh]
mov ecx, dword ptr [esi + 06Ch]
sub eax, edx
mov dword ptr [esi + 070h], ecx
mov dword ptr [esi + 06Ch], eax
mov dword ptr [esi + 07Ch], 0FFFFFFFFh
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 050h], eax
jmp short loc_4eb76f
loc_4eb71f:
push edi
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad21ChangeStationUpJustUpEv
test al, al
je short loc_4eb748
mov eax, dword ptr [esi + 06Ch]
mov dword ptr [esi + 070h], eax
inc eax
mov dword ptr [esi + 06Ch], eax
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 050h], ecx
jmp short loc_4eb76f
loc_4eb748:
push edi
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad23ChangeStationDownJustUpEv
test al, al
je short loc_4eb775
mov eax, dword ptr [esi + 06Ch]
mov dword ptr [esi + 070h], eax
dec eax
mov dword ptr [esi + 06Ch], eax
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 050h], edx
loc_4eb76f:
mov byte ptr [esi + 1], bl
mov byte ptr [esi + 6], bl
loc_4eb775:
cmp dword ptr [esi + 06Ch], edi
jne short loc_4eb783
cmp dword ptr [esi + 070h], edi
je near ptr loc_4eb881
loc_4eb783:
mov al, byte ptr [esi + 0ADh]
add al, byte ptr [esi + 06Ch]
test al, al
mov byte ptr [esp + 0Ch], al
jg short loc_4eb798
add al, 0Dh
jmp short loc_4eb79e
loc_4eb798:
cmp al, 0Eh
jl short loc_4eb7a2
add al, 0F3h
loc_4eb79e:
mov byte ptr [esp + 0Ch], al
loc_4eb7a2:
cmp al, 0Dh
je near ptr loc_4eb831
cmp al, 0Ch
jne short loc_4eb7b7
cmp word ptr ds:[unk_b6b976], di
jbe short loc_4eb831
loc_4eb7b7:
cmp byte ptr [esi + 0E9h], 0Dh
jne short loc_4eb7db
push 03F800000h
push edi
push 025h
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine24ReportFrontendAudioEventEiff
mov byte ptr [esi + 0E9h], 0FFh
jmp short loc_4eb7e4
loc_4eb7db:
push edi
push edi
mov ecx, esi
call near ptr _ZN20CAERadioTrackManager9StopRadioEP21tVehicleAudioSettingsh
loc_4eb7e4:
push 03F800000h
push edi
push 022h
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine24ReportFrontendAudioEventEiff
fld dword ptr ds:[unk_b6f14c]
fcomp dword ptr ds:[unk_858c20]
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
fnstsw ax
test ah, 041h
mov eax, 0FA0h
je short loc_4eb819
mov eax, 07D0h
loc_4eb819:
mov edx, dword ptr [esi + 050h]
add edx, 05DCh
cmp ecx, edx
jbe short loc_4eb881
mov edx, dword ptr [esi + 060h]
add edx, eax
cmp ecx, edx
jbe short loc_4eb881
jmp short loc_4eb85e
loc_4eb831:
push edi
push edi
mov ecx, esi
call near ptr _ZN20CAERadioTrackManager9StopRadioEP21tVehicleAudioSettingsh
push 03F800000h
push edi
push 026h
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine24ReportFrontendAudioEventEiff
push 03F800000h
push edi
push 023h
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine24ReportFrontendAudioEventEiff
loc_4eb85e:
mov eax, dword ptr [esi + 0ECh]
mov edx, dword ptr [esp + 0Ch]
xor ecx, ecx
mov cl, byte ptr [esi + 0EAh]
push edi
push eax
push ecx
mov ecx, esi
push edx
call near ptr _ZN20CAERadioTrackManager10StartRadioEaafh
mov dword ptr [esi + 06Ch], edi
mov dword ptr [esi + 070h], edi
loc_4eb881:
pop edi
pop ebx
loc_4eb883:
pop esi
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
