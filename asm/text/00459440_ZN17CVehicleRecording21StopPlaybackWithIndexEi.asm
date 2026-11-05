.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CMemoryMgr4FreeEPv:near
extern _ZN10CStreaming11RemoveModelEi:near
extern _ZN17CVehicleRecording15pPlaybackBufferE:byte
extern _ZN17CVehicleRecording16bPlaybackGoingOnE:byte
extern _ZN17CVehicleRecording18PlaybackBufferSizeE:byte
extern _ZN17CVehicleRecording19pVehicleForPlaybackE:byte
extern unk_97d670:byte
extern unk_97d884:byte
extern unk_97d88c:byte
public _ZN17CVehicleRecording21StopPlaybackWithIndexEi
public loc_459466
public loc_4594b6
.text segment byte public use32 'CODE'
_ZN17CVehicleRecording21StopPlaybackWithIndexEi:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [eax*4 + _ZN17CVehicleRecording19pVehicleForPlaybackE]
push ebx
xor ebx, ebx
cmp ecx, ebx
push esi
push edi
je short loc_459466
mov byte ptr [ecx + 0424h], 0FFh
mov ecx, dword ptr [eax*4 + _ZN17CVehicleRecording19pVehicleForPlaybackE]
and dword ptr [ecx + 040h], 0FFFFFFFBh
loc_459466:
mov edi, dword ptr [eax*4 + unk_97d670]
mov esi, edi
shl esi, 4
mov dword ptr [eax*4 + _ZN17CVehicleRecording19pVehicleForPlaybackE], ebx
mov dword ptr [eax*4 + _ZN17CVehicleRecording15pPlaybackBufferE], ebx
mov dword ptr [eax*4 + _ZN17CVehicleRecording18PlaybackBufferSizeE], ebx
mov byte ptr [eax + _ZN17CVehicleRecording16bPlaybackGoingOnE], bl
dec byte ptr [esi + unk_97d88c]
jne short loc_4594b6
mov eax, dword ptr [esi + unk_97d884]
push eax
call near ptr _ZN10CMemoryMgr4FreeEPv
add edi, 0649Bh
push edi
mov dword ptr [esi + unk_97d884], ebx
call near ptr _ZN10CStreaming11RemoveModelEi
add esp, 8
loc_4594b6:
pop edi
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
