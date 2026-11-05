.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN15CAEAudioUtility18ResolveProbabilityEf:near
extern _ZN20CAERadioTrackManager23QueueUpTracksForStationEaPaaP14tRadioSettings:near
extern _ZN20CAERadioTrackManager27AddMusicTrackIndexToHistoryEaa:near
extern unk_ba67f8:byte
public _ZN20CAERadioTrackManager22ChooseTracksForStationEa
public loc_4eb1a0
public loc_4eb22d
public loc_4eb255
public loc_4eb26b
public loc_4eb280
public loc_4eb287
public loc_4eb297
public loc_4eb29e
public loc_4eb2e1
public loc_4eb317
public loc_4eb346
public loc_4eb359
public loc_4eb37a
public loc_4eb39e
.text segment byte public use32 'CODE'
_ZN20CAERadioTrackManager22ChooseTracksForStationEa:
push ecx
push ebx
push esi
mov esi, ecx
push edi
lea edi, [esi + 088h]
mov byte ptr [esp + 0Fh], 0
lea eax, [esi + 0BBh]
mov ecx, edi
mov edx, 5
mov bl, 6
loc_4eb1a0:
mov dword ptr [ecx], 0FFFFFFFFh
add ecx, 4
mov byte ptr [eax - 7], bl
mov byte ptr [eax], 0FFh
inc eax
dec edx
jne short loc_4eb1a0
push 03F733333h
call near ptr _ZN15CAEAudioUtility18ResolveProbabilityEf
mov ebx, dword ptr [esp + 018h]
add esp, 4
test al, al
je near ptr loc_4eb346
cmp bl, 0Ch
jne short loc_4eb22d
push edi
push 4
lea eax, [esp + 017h]
push eax
push 0Ch
mov ecx, esi
call near ptr _ZN20CAERadioTrackManager23QueueUpTracksForStationEaPaaP14tRadioSettings
push edi
push 4
lea ecx, [esp + 017h]
push ecx
push 0Ch
mov ecx, esi
call near ptr _ZN20CAERadioTrackManager23QueueUpTracksForStationEaPaaP14tRadioSettings
mov al, byte ptr ds:[unk_ba67f8]
test al, al
jne near ptr loc_4eb297
push 03E2E147Bh
call near ptr _ZN15CAEAudioUtility18ResolveProbabilityEf
add esp, 4
test al, al
je near ptr loc_4eb297
push edi
push 1
lea edx, [esp + 017h]
push edx
push 0Ch
mov ecx, esi
call near ptr _ZN20CAERadioTrackManager23QueueUpTracksForStationEaPaaP14tRadioSettings
pop edi
pop esi
pop ebx
pop ecx
ret 4
loc_4eb22d:
push 03F666666h
call near ptr _ZN15CAEAudioUtility18ResolveProbabilityEf
add esp, 4
test al, al
je short loc_4eb255
push edi
push 4
lea eax, [esp + 017h]
push eax
push ebx
mov ecx, esi
call near ptr _ZN20CAERadioTrackManager23QueueUpTracksForStationEaPaaP14tRadioSettings
pop edi
pop esi
pop ebx
pop ecx
ret 4
loc_4eb255:
push 03F000000h
call near ptr _ZN15CAEAudioUtility18ResolveProbabilityEf
add esp, 4
test al, al
je short loc_4eb29e
push 03F000000h
loc_4eb26b:
call near ptr _ZN15CAEAudioUtility18ResolveProbabilityEf
add esp, 4
test al, al
je short loc_4eb287
push edi
push 0
lea ecx, [esp + 017h]
push ecx
push ebx
loc_4eb280:
mov ecx, esi
call near ptr _ZN20CAERadioTrackManager23QueueUpTracksForStationEaPaaP14tRadioSettings
loc_4eb287:
push edi
push 3
lea edx, [esp + 017h]
push edx
push ebx
mov ecx, esi
call near ptr _ZN20CAERadioTrackManager23QueueUpTracksForStationEaPaaP14tRadioSettings
loc_4eb297:
pop edi
pop esi
pop ebx
pop ecx
ret 4
loc_4eb29e:
push edi
push 5
lea eax, [esp + 017h]
push eax
push ebx
mov ecx, esi
call near ptr _ZN20CAERadioTrackManager23QueueUpTracksForStationEaPaaP14tRadioSettings
movsx ecx, byte ptr [esp + 0Fh]
xor edx, edx
mov dl, byte ptr [ecx + esi*1 + 0BAh]
mov ecx, esi
push edx
push ebx
call near ptr _ZN20CAERadioTrackManager27AddMusicTrackIndexToHistoryEaa
test bl, bl
jne short loc_4eb2e1
push edi
push 2
lea eax, [esp + 017h]
push eax
push 0
mov ecx, esi
call near ptr _ZN20CAERadioTrackManager23QueueUpTracksForStationEaPaaP14tRadioSettings
pop edi
pop esi
pop ebx
pop ecx
ret 4
loc_4eb2e1:
push 03F000000h
call near ptr _ZN15CAEAudioUtility18ResolveProbabilityEf
add esp, 4
test al, al
push 03F000000h
jne near ptr loc_4eb26b
call near ptr _ZN15CAEAudioUtility18ResolveProbabilityEf
add esp, 4
test al, al
je short loc_4eb317
push edi
push 0
lea eax, [esp + 017h]
push eax
push ebx
mov ecx, esi
call near ptr _ZN20CAERadioTrackManager23QueueUpTracksForStationEaPaaP14tRadioSettings
loc_4eb317:
push edi
push 2
lea ecx, [esp + 017h]
push ecx
push ebx
mov ecx, esi
call near ptr _ZN20CAERadioTrackManager23QueueUpTracksForStationEaPaaP14tRadioSettings
test al, al
jne near ptr loc_4eb297
push edi
push 1
lea edx, [esp + 017h]
push edx
push ebx
mov ecx, esi
call near ptr _ZN20CAERadioTrackManager23QueueUpTracksForStationEaPaaP14tRadioSettings
pop edi
pop esi
pop ebx
pop ecx
ret 4
loc_4eb346:
test bl, bl
jne short loc_4eb359
push edi
push 2
lea eax, [esp + 017h]
push eax
push 0
jmp near ptr loc_4eb280
loc_4eb359:
push 03F000000h
call near ptr _ZN15CAEAudioUtility18ResolveProbabilityEf
add esp, 4
test al, al
je short loc_4eb37a
push edi
push 0
lea ecx, [esp + 017h]
push ecx
push ebx
mov ecx, esi
call near ptr _ZN20CAERadioTrackManager23QueueUpTracksForStationEaPaaP14tRadioSettings
loc_4eb37a:
push edi
push 2
lea edx, [esp + 017h]
push edx
push ebx
mov ecx, esi
call near ptr _ZN20CAERadioTrackManager23QueueUpTracksForStationEaPaaP14tRadioSettings
test al, al
jne short loc_4eb39e
push edi
push 1
lea eax, [esp + 017h]
push eax
push ebx
mov ecx, esi
call near ptr _ZN20CAERadioTrackManager23QueueUpTracksForStationEaPaaP14tRadioSettings
loc_4eb39e:
cmp bl, 0Ch
jne near ptr loc_4eb287
push edi
push 4
lea ecx, [esp + 017h]
push ecx
push 0Ch
mov ecx, esi
call near ptr _ZN20CAERadioTrackManager23QueueUpTracksForStationEaPaaP14tRadioSettings
pop edi
pop esi
pop ebx
pop ecx
ret 4
db 090h
.text ends
end
