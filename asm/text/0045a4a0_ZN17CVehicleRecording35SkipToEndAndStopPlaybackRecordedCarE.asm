.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CMemoryMgr4FreeEPv:near
extern _ZN10CStreaming11RemoveModelEi:near
extern _ZN17CVehicleRecording15pPlaybackBufferE:byte
extern _ZN17CVehicleRecording16bPlaybackGoingOnE:byte
extern _ZN17CVehicleRecording17RestoreInfoForCarEP8CVehicleP22CVehicleStateEachFrameb:near
extern _ZN17CVehicleRecording18PlaybackBufferSizeE:byte
extern _ZN17CVehicleRecording19pVehicleForPlaybackE:byte
extern unk_97d670:byte
extern unk_97d6f1:byte
extern unk_97d6f2:byte
extern unk_97d6f3:byte
extern unk_97d6f4:byte
extern unk_97d6f5:byte
extern unk_97d6f6:byte
extern unk_97d6f7:byte
extern unk_97d844:byte
extern unk_97d848:byte
extern unk_97d84c:byte
extern unk_97d850:byte
extern unk_97d854:byte
extern unk_97d858:byte
extern unk_97d85c:byte
extern unk_97d884:byte
extern unk_97d88c:byte
public _ZN17CVehicleRecording35SkipToEndAndStopPlaybackRecordedCarEP8CVehicle
public loc_45a4b0
public loc_45a4c5
public loc_45a4d6
public loc_45a4e7
public loc_45a4f8
public loc_45a509
public loc_45a51a
public loc_45a52b
public loc_45a53c
public loc_45a54c
public loc_45a54f
public loc_45a554
public loc_45a559
public loc_45a55e
public loc_45a563
public loc_45a568
public loc_45a56b
public loc_45a607
.text segment byte public use32 'CODE'
_ZN17CVehicleRecording35SkipToEndAndStopPlaybackRecordedCarEP8CVehicle:
push ebx
push esi
push edi
mov edi, dword ptr [esp + 010h]
xor ebx, ebx
xor esi, esi
jmp short loc_45a4b0
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_45a4b0:
cmp byte ptr [esi + _ZN17CVehicleRecording16bPlaybackGoingOnE], bl
je short loc_45a4c5
cmp dword ptr [esi*4 + _ZN17CVehicleRecording19pVehicleForPlaybackE], edi
je near ptr loc_45a56b
loc_45a4c5:
cmp byte ptr [esi + unk_97d6f1], bl
je short loc_45a4d6
cmp dword ptr [esi*4 + unk_97d844], edi
je short loc_45a54c
loc_45a4d6:
cmp byte ptr [esi + unk_97d6f2], bl
je short loc_45a4e7
cmp dword ptr [esi*4 + unk_97d848], edi
je short loc_45a54f
loc_45a4e7:
cmp byte ptr [esi + unk_97d6f3], bl
je short loc_45a4f8
cmp dword ptr [esi*4 + unk_97d84c], edi
je short loc_45a554
loc_45a4f8:
cmp byte ptr [esi + unk_97d6f4], bl
je short loc_45a509
cmp dword ptr [esi*4 + unk_97d850], edi
je short loc_45a559
loc_45a509:
cmp byte ptr [esi + unk_97d6f5], bl
je short loc_45a51a
cmp dword ptr [esi*4 + unk_97d854], edi
je short loc_45a55e
loc_45a51a:
cmp byte ptr [esi + unk_97d6f6], bl
je short loc_45a52b
cmp dword ptr [esi*4 + unk_97d858], edi
je short loc_45a563
loc_45a52b:
cmp byte ptr [esi + unk_97d6f7], bl
je short loc_45a53c
cmp dword ptr [esi*4 + unk_97d85c], edi
je short loc_45a568
loc_45a53c:
add esi, 8
cmp esi, 010h
jl near ptr loc_45a4b0
pop edi
pop esi
pop ebx
ret
loc_45a54c:
inc esi
jmp short loc_45a56b
loc_45a54f:
add esi, 2
jmp short loc_45a56b
loc_45a554:
add esi, 3
jmp short loc_45a56b
loc_45a559:
add esi, 4
jmp short loc_45a56b
loc_45a55e:
add esi, 5
jmp short loc_45a56b
loc_45a563:
add esi, 6
jmp short loc_45a56b
loc_45a568:
add esi, 7
loc_45a56b:
cmp esi, 010h
jge near ptr loc_45a607
mov eax, dword ptr [esi*4 + _ZN17CVehicleRecording19pVehicleForPlaybackE]
and dword ptr [eax + 040h], 0FFFFFFFBh
mov eax, dword ptr [esi*4 + _ZN17CVehicleRecording18PlaybackBufferSizeE]
mov ecx, dword ptr [esi*4 + _ZN17CVehicleRecording15pPlaybackBufferE]
lea edx, [eax + ecx*1 - 020h]
mov eax, dword ptr [esi*4 + _ZN17CVehicleRecording19pVehicleForPlaybackE]
push ebx
push edx
push eax
call near ptr _ZN17CVehicleRecording17RestoreInfoForCarEP8CVehicleP22CVehicleStateEachFrameb
mov ecx, dword ptr [esi*4 + _ZN17CVehicleRecording19pVehicleForPlaybackE]
mov edx, dword ptr [ecx]
add esp, 0Ch
push ebx
call dword ptr [edx + 05Ch]
mov dword ptr [esi*4 + _ZN17CVehicleRecording19pVehicleForPlaybackE], ebx
mov dword ptr [esi*4 + _ZN17CVehicleRecording15pPlaybackBufferE], ebx
mov dword ptr [esi*4 + _ZN17CVehicleRecording18PlaybackBufferSizeE], ebx
mov byte ptr [esi + _ZN17CVehicleRecording16bPlaybackGoingOnE], bl
mov byte ptr [edi + 0424h], 0FFh
mov esi, dword ptr [esi*4 + unk_97d670]
mov edi, esi
shl edi, 4
dec byte ptr [edi + unk_97d88c]
jne short loc_45a607
mov eax, dword ptr [edi + unk_97d884]
push eax
call near ptr _ZN10CMemoryMgr4FreeEPv
add esi, 0649Bh
push esi
mov dword ptr [edi + unk_97d884], ebx
call near ptr _ZN10CStreaming11RemoveModelEi
add esp, 8
loc_45a607:
pop edi
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h
.text ends
end
