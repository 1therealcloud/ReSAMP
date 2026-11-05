.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17CVehicleRecording15bPlaybackPausedE:byte
extern _ZN17CVehicleRecording15pPlaybackBufferE:byte
extern _ZN17CVehicleRecording16bPlaybackGoingOnE:byte
extern _ZN17CVehicleRecording19pVehicleForPlaybackE:byte
extern unk_97d6d4:byte
extern unk_97d6d8:byte
extern unk_97d6dc:byte
extern unk_97d6f4:byte
extern unk_97d6f8:byte
extern unk_97d6fc:byte
extern unk_97d88c:byte
extern unk_97f63c:byte
public _ZN17CVehicleRecording4InitEv
public loc_4593e1
.text segment byte public use32 'CODE'
_ZN17CVehicleRecording4InitEv:
xor ecx, ecx
mov dword ptr ds:[_ZN17CVehicleRecording16bPlaybackGoingOnE], ecx
xor eax, eax
mov dword ptr ds:[unk_97d6f4], ecx
mov dword ptr ds:[unk_97d6f8], ecx
mov dword ptr ds:[_ZN17CVehicleRecording15bPlaybackPausedE], eax
push edi
mov dword ptr ds:[unk_97d6fc], ecx
mov dword ptr ds:[unk_97d6d4], eax
mov dword ptr ds:[unk_97d6d8], eax
mov ecx, 010h
mov edi, offset _ZN17CVehicleRecording15pPlaybackBufferE
rep stosd
mov ecx, 010h
mov edi, offset _ZN17CVehicleRecording19pVehicleForPlaybackE
rep stosd
mov dword ptr ds:[unk_97d6dc], eax
mov eax, offset unk_97d88c
xor ecx, ecx
pop edi
loc_4593e1:
mov dword ptr [eax - 8], ecx
mov byte ptr [eax], cl
add eax, 010h
cmp eax, offset unk_97f63c
jl short loc_4593e1
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
