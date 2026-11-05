.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AudioEngine:byte
extern _ZN12CAudioEngine10StartRadioEaa:near
extern _ZN12CAudioEngine24ReportFrontendAudioEventEiff:near
extern _ZN12CAudioEngine9StopRadioEP21tVehicleAudioSettingsh:near
extern _ZN12CMenuManager15ResetHelperTextEv:near
extern _ZN12CMenuManager29DoSettingsBeforeStartingAGameEv:near
extern _ZN5CGame16bMissionPackGameE:byte
extern unk_8ce010:byte
extern unk_8ce011:byte
extern unk_8ce01c:byte
public _ZN12CMenuManager17SwitchToNewScreenEa
public loc_5736bc
public loc_5736d5
public loc_5736d9
public loc_5736fb
public loc_573719
public loc_57372e
public loc_573743
public loc_573758
public loc_57377d
public loc_573783
public loc_573793
public loc_5737bd
public loc_5737d8
public loc_573803
public loc_57381e
public loc_573830
.text segment byte public use32 'CODE'
_ZN12CMenuManager17SwitchToNewScreenEa:
push esi
mov esi, ecx
mov al, byte ptr [esi + 015Dh]
mov byte ptr [esi + 015Eh], al
mov byte ptr [esi + 01AEAh], 0
call near ptr _ZN12CMenuManager15ResetHelperTextEv
cmp byte ptr [esi + 015Dh], 4
jne short loc_5736bc
mov ecx, dword ptr [esi + 0C8h]
mov edx, dword ptr [esi + 0D4h]
mov dword ptr [esi + 0CCh], ecx
mov dword ptr [esi + 0D8h], edx
loc_5736bc:
mov al, byte ptr [esp + 8]
test al, al
je short loc_5736d5
cmp al, 0FEh
je short loc_5736d9
mov dword ptr [esi + 054h], 0
mov byte ptr [esi + 015Dh], al
loc_5736d5:
cmp al, 0FEh
jne short loc_573758
loc_5736d9:
mov al, byte ptr [esi + 0E9h]
test al, al
movsx eax, byte ptr [esi + 015Dh]
mov ecx, eax
je short loc_5736fb
dec ecx
je short loc_573743
sub ecx, 020h
je short loc_57372e
sub ecx, 2
je short loc_573719
mov ecx, eax
loc_5736fb:
imul ecx, ecx, 0E2h
imul eax, eax, 0E2h
movsx edx, byte ptr [ecx + unk_8ce011]
mov dword ptr [esi + 054h], edx
mov al, byte ptr [eax + unk_8ce010]
jmp short loc_57377d
loc_573719:
imul eax, eax, 0E2h
mov dword ptr [esi + 054h], 2
mov al, byte ptr [eax + unk_8ce010]
jmp short loc_57377d
loc_57372e:
imul eax, eax, 0E2h
mov dword ptr [esi + 054h], 1
mov al, byte ptr [eax + unk_8ce010]
jmp short loc_57377d
loc_573743:
imul eax, eax, 0E2h
mov dword ptr [esi + 054h], 0
mov al, byte ptr [eax + unk_8ce010]
jmp short loc_57377d
loc_573758:
test al, al
jne short loc_573783
movsx ecx, byte ptr [esi + 015Dh]
mov eax, dword ptr [esi + 054h]
imul ecx, ecx, 0E2h
lea edx, [eax + eax*8]
mov al, byte ptr [ecx + edx*2 + unk_8ce01c]
mov dword ptr [esi + 054h], 0
loc_57377d:
mov byte ptr [esi + 015Dh], al
loc_573783:
cmp byte ptr [esi + 015Dh], 010h
jne short loc_573793
mov dword ptr [esi + 054h], 9
loc_573793:
cmp byte ptr [esi + 015Eh], 3
jne short loc_5737bd
push 0
push 0
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine9StopRadioEP21tVehicleAudioSettingsh
push 03F800000h
push 0
push 023h
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine24ReportFrontendAudioEventEiff
loc_5737bd:
cmp byte ptr [esi + 015Dh], 3
jne short loc_5737d8
xor ecx, ecx
mov cl, byte ptr [esi + 052h]
push 0
push ecx
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine10StartRadioEaa
loc_5737d8:
mov al, byte ptr [esi + 0E9h]
test al, al
je short loc_573830
movsx eax, byte ptr [esi + 015Dh]
sub eax, 6
je short loc_57381e
sub eax, 2
je short loc_573803
sub eax, 3
jne short loc_573830
mov byte ptr [esi + 015Dh], 0Dh
pop esi
ret 4
loc_573803:
mov dl, byte ptr [esi + 0160h]
mov ecx, esi
mov byte ptr ds:[_ZN5CGame16bMissionPackGameE], dl
call near ptr _ZN12CMenuManager29DoSettingsBeforeStartingAGameEv
mov byte ptr [esi + 032h], 1
pop esi
ret 4
loc_57381e:
mov ecx, esi
mov byte ptr ds:[_ZN5CGame16bMissionPackGameE], 0
call near ptr _ZN12CMenuManager29DoSettingsBeforeStartingAGameEv
mov byte ptr [esi + 032h], 1
loc_573830:
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
