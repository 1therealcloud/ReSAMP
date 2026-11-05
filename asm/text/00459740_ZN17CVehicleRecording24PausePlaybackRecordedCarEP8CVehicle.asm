.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17CVehicleRecording15bPlaybackPausedE:byte
extern _ZN17CVehicleRecording16bPlaybackGoingOnE:byte
extern _ZN17CVehicleRecording19pVehicleForPlaybackE:byte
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
public _ZN17CVehicleRecording24PausePlaybackRecordedCarEP8CVehicle
public loc_459746
public loc_45975d
public loc_459774
public loc_459787
public loc_45979a
public loc_4597ad
public loc_4597c0
public loc_4597d3
public loc_4597e6
public loc_4597fa
public loc_459803
public loc_45980e
public loc_459819
public loc_459824
public loc_45982f
public loc_45983a
public loc_45983d
.text segment byte public use32 'CODE'
_ZN17CVehicleRecording24PausePlaybackRecordedCarEP8CVehicle:
mov ecx, dword ptr [esp + 4]
xor eax, eax
loc_459746:
mov dl, byte ptr [eax + _ZN17CVehicleRecording16bPlaybackGoingOnE]
test dl, dl
je short loc_45975d
cmp dword ptr [eax*4 + _ZN17CVehicleRecording19pVehicleForPlaybackE], ecx
je near ptr loc_45983d
loc_45975d:
mov dl, byte ptr [eax + unk_97d6f1]
test dl, dl
je short loc_459774
cmp dword ptr [eax*4 + unk_97d844], ecx
je near ptr loc_4597fa
loc_459774:
mov dl, byte ptr [eax + unk_97d6f2]
test dl, dl
je short loc_459787
cmp dword ptr [eax*4 + unk_97d848], ecx
je short loc_459803
loc_459787:
mov dl, byte ptr [eax + unk_97d6f3]
test dl, dl
je short loc_45979a
cmp dword ptr [eax*4 + unk_97d84c], ecx
je short loc_45980e
loc_45979a:
mov dl, byte ptr [eax + unk_97d6f4]
test dl, dl
je short loc_4597ad
cmp dword ptr [eax*4 + unk_97d850], ecx
je short loc_459819
loc_4597ad:
mov dl, byte ptr [eax + unk_97d6f5]
test dl, dl
je short loc_4597c0
cmp dword ptr [eax*4 + unk_97d854], ecx
je short loc_459824
loc_4597c0:
mov dl, byte ptr [eax + unk_97d6f6]
test dl, dl
je short loc_4597d3
cmp dword ptr [eax*4 + unk_97d858], ecx
je short loc_45982f
loc_4597d3:
mov dl, byte ptr [eax + unk_97d6f7]
test dl, dl
je short loc_4597e6
cmp dword ptr [eax*4 + unk_97d85c], ecx
je short loc_45983a
loc_4597e6:
add eax, 8
cmp eax, 010h
jl near ptr loc_459746
mov byte ptr [eax + _ZN17CVehicleRecording15bPlaybackPausedE], 1
ret
loc_4597fa:
inc eax
mov byte ptr [eax + _ZN17CVehicleRecording15bPlaybackPausedE], 1
ret
loc_459803:
add eax, 2
mov byte ptr [eax + _ZN17CVehicleRecording15bPlaybackPausedE], 1
ret
loc_45980e:
add eax, 3
mov byte ptr [eax + _ZN17CVehicleRecording15bPlaybackPausedE], 1
ret
loc_459819:
add eax, 4
mov byte ptr [eax + _ZN17CVehicleRecording15bPlaybackPausedE], 1
ret
loc_459824:
add eax, 5
mov byte ptr [eax + _ZN17CVehicleRecording15bPlaybackPausedE], 1
ret
loc_45982f:
add eax, 6
mov byte ptr [eax + _ZN17CVehicleRecording15bPlaybackPausedE], 1
ret
loc_45983a:
add eax, 7
loc_45983d:
mov byte ptr [eax + _ZN17CVehicleRecording15bPlaybackPausedE], 1
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
