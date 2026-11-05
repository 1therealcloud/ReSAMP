.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17CVehicleRecording13PlaybackIndexE:byte
extern _ZN17CVehicleRecording13PlaybackSpeedE:byte
extern _ZN17CVehicleRecording14StreamingArrayE:byte
extern _ZN17CVehicleRecording15bPlaybackLoopedE:byte
extern _ZN17CVehicleRecording15bPlaybackPausedE:byte
extern _ZN17CVehicleRecording15pPlaybackBufferE:byte
extern _ZN17CVehicleRecording16NumPlayBackFilesE:byte
extern _ZN17CVehicleRecording16bPlaybackGoingOnE:byte
extern _ZN17CVehicleRecording18PlaybackBufferSizeE:byte
extern _ZN17CVehicleRecording19PlaybackRunningTimeE:byte
extern _ZN17CVehicleRecording19pVehicleForPlaybackE:byte
extern _ZN17CVehicleRecording33SetRecordingToPointClosestToCoorsEi7CVector:near
extern _ZN17CVehicleRecording9bUseCarAIE:byte
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern unk_97d670:byte
extern unk_97d6f1:byte
extern unk_97d6f2:byte
extern unk_97d6f3:byte
extern unk_97d6f4:byte
extern unk_97d6f5:byte
extern unk_97d6f6:byte
extern unk_97d6f7:byte
extern unk_97d884:byte
extern unk_97d888:byte
extern unk_97d88c:byte
public _ZN17CVehicleRecording24StartPlaybackRecordedCarEP8CVehiclejbb
public loc_45a99c
public loc_45a9a8
public loc_45a9aa
public loc_45a9ac
public loc_45aa0a
public loc_45aa0e
public loc_45aa11
public loc_45aa16
public loc_45aa1b
public loc_45aa20
public loc_45aa25
public loc_45aa2a
public loc_45aa2d
public loc_45aac3
public loc_45aac6
public loc_45aaf1
.text segment byte public use32 'CODE'
_ZN17CVehicleRecording24StartPlaybackRecordedCarEP8CVehiclejbb:
mov edx, dword ptr ds:[_ZN17CVehicleRecording16NumPlayBackFilesE]
push ebx
push ebp
push esi
xor eax, eax
test edx, edx
push edi
jle short loc_45a9a8
mov esi, dword ptr [esp + 018h]
mov ecx, offset _ZN17CVehicleRecording14StreamingArrayE
lea esp, [esp]
loc_45a99c:
cmp dword ptr [ecx], esi
je short loc_45aa0a
inc eax
add ecx, 010h
cmp eax, edx
jl short loc_45a99c
loc_45a9a8:
xor ebp, ebp
loc_45a9aa:
xor ebx, ebx
loc_45a9ac:
mov al, byte ptr [ebx + _ZN17CVehicleRecording16bPlaybackGoingOnE]
test al, al
je near ptr loc_45aa2d
mov al, byte ptr [ebx + unk_97d6f1]
test al, al
je short loc_45aa0e
mov al, byte ptr [ebx + unk_97d6f2]
test al, al
je short loc_45aa11
mov al, byte ptr [ebx + unk_97d6f3]
test al, al
je short loc_45aa16
mov al, byte ptr [ebx + unk_97d6f4]
test al, al
je short loc_45aa1b
mov al, byte ptr [ebx + unk_97d6f5]
test al, al
je short loc_45aa20
mov al, byte ptr [ebx + unk_97d6f6]
test al, al
je short loc_45aa25
mov al, byte ptr [ebx + unk_97d6f7]
test al, al
je short loc_45aa2a
add ebx, 8
cmp ebx, 010h
jl short loc_45a9ac
jmp short loc_45aa2d
loc_45aa0a:
mov ebp, eax
jmp short loc_45a9aa
loc_45aa0e:
inc ebx
jmp short loc_45aa2d
loc_45aa11:
add ebx, 2
jmp short loc_45aa2d
loc_45aa16:
add ebx, 3
jmp short loc_45aa2d
loc_45aa1b:
add ebx, 4
jmp short loc_45aa2d
loc_45aa20:
add ebx, 5
jmp short loc_45aa2d
loc_45aa25:
add ebx, 6
jmp short loc_45aa2d
loc_45aa2a:
add ebx, 7
loc_45aa2d:
mov edi, dword ptr [esp + 014h]
lea esi, [ebx*4 + _ZN17CVehicleRecording19pVehicleForPlaybackE]
push esi
mov ecx, edi
mov dword ptr [esi], edi
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
mov al, byte ptr [esp + 020h]
mov byte ptr [ebx + _ZN17CVehicleRecording15bPlaybackLoopedE], al
mov dword ptr [ebx*4 + unk_97d670], ebp
shl ebp, 4
mov eax, ebp
mov edx, dword ptr [eax + unk_97d884]
mov dword ptr [ebx*4 + _ZN17CVehicleRecording15pPlaybackBufferE], edx
mov edx, dword ptr [eax + unk_97d888]
xor ecx, ecx
mov dword ptr [ebx*4 + _ZN17CVehicleRecording18PlaybackBufferSizeE], edx
inc byte ptr [eax + unk_97d88c]
mov al, byte ptr [esp + 01Ch]
mov byte ptr [ebx + _ZN17CVehicleRecording9bUseCarAIE], al
test al, al
mov eax, dword ptr [esi]
mov dword ptr [ebx*4 + _ZN17CVehicleRecording13PlaybackIndexE], ecx
mov dword ptr [ebx*4 + _ZN17CVehicleRecording19PlaybackRunningTimeE], ecx
mov dword ptr [ebx*4 + _ZN17CVehicleRecording13PlaybackSpeedE], 03F800000h
mov byte ptr [ebx + _ZN17CVehicleRecording16bPlaybackGoingOnE], 1
mov byte ptr [ebx + _ZN17CVehicleRecording15bPlaybackPausedE], cl
je short loc_45aaf1
mov byte ptr [eax + 03BAh], 022h
mov eax, dword ptr [edi + 014h]
cmp eax, ecx
je short loc_45aac3
add eax, 030h
jmp short loc_45aac6
loc_45aac3:
lea eax, [edi + 4]
loc_45aac6:
mov edx, dword ptr [eax]
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 4], edx
push ebx
mov dword ptr [ecx + 8], eax
call near ptr _ZN17CVehicleRecording33SetRecordingToPointClosestToCoorsEi7CVector
mov ecx, dword ptr [esi]
add esp, 010h
mov byte ptr [ecx + 0424h], bl
pop edi
pop esi
pop ebp
pop ebx
ret
loc_45aaf1:
or dword ptr [eax + 040h], 4
mov eax, dword ptr [esi]
mov ecx, dword ptr [eax + 040h]
and ecx, 0FFFFFFF7h
pop edi
mov dword ptr [eax + 040h], ecx
mov edx, dword ptr [esi]
pop esi
pop ebp
mov byte ptr [edx + 0424h], bl
pop ebx
ret
db 090h,090h,090h
.text ends
end
