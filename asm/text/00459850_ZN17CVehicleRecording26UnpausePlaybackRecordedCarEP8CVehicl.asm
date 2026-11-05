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
public _ZN17CVehicleRecording26UnpausePlaybackRecordedCarEP8CVehicle
public loc_459856
public loc_45986d
public loc_459884
public loc_459897
public loc_4598aa
public loc_4598bd
public loc_4598d0
public loc_4598e3
public loc_4598f6
public loc_45990a
public loc_459913
public loc_45991e
public loc_459929
public loc_459934
public loc_45993f
public loc_45994a
public loc_45994d
.text segment byte public use32 'CODE'
_ZN17CVehicleRecording26UnpausePlaybackRecordedCarEP8CVehicle:
mov ecx, dword ptr [esp + 4]
xor eax, eax
loc_459856:
mov dl, byte ptr [eax + _ZN17CVehicleRecording16bPlaybackGoingOnE]
test dl, dl
je short loc_45986d
cmp dword ptr [eax*4 + _ZN17CVehicleRecording19pVehicleForPlaybackE], ecx
je near ptr loc_45994d
loc_45986d:
mov dl, byte ptr [eax + unk_97d6f1]
test dl, dl
je short loc_459884
cmp dword ptr [eax*4 + unk_97d844], ecx
je near ptr loc_45990a
loc_459884:
mov dl, byte ptr [eax + unk_97d6f2]
test dl, dl
je short loc_459897
cmp dword ptr [eax*4 + unk_97d848], ecx
je short loc_459913
loc_459897:
mov dl, byte ptr [eax + unk_97d6f3]
test dl, dl
je short loc_4598aa
cmp dword ptr [eax*4 + unk_97d84c], ecx
je short loc_45991e
loc_4598aa:
mov dl, byte ptr [eax + unk_97d6f4]
test dl, dl
je short loc_4598bd
cmp dword ptr [eax*4 + unk_97d850], ecx
je short loc_459929
loc_4598bd:
mov dl, byte ptr [eax + unk_97d6f5]
test dl, dl
je short loc_4598d0
cmp dword ptr [eax*4 + unk_97d854], ecx
je short loc_459934
loc_4598d0:
mov dl, byte ptr [eax + unk_97d6f6]
test dl, dl
je short loc_4598e3
cmp dword ptr [eax*4 + unk_97d858], ecx
je short loc_45993f
loc_4598e3:
mov dl, byte ptr [eax + unk_97d6f7]
test dl, dl
je short loc_4598f6
cmp dword ptr [eax*4 + unk_97d85c], ecx
je short loc_45994a
loc_4598f6:
add eax, 8
cmp eax, 010h
jl near ptr loc_459856
mov byte ptr [eax + _ZN17CVehicleRecording15bPlaybackPausedE], 0
ret
loc_45990a:
inc eax
mov byte ptr [eax + _ZN17CVehicleRecording15bPlaybackPausedE], 0
ret
loc_459913:
add eax, 2
mov byte ptr [eax + _ZN17CVehicleRecording15bPlaybackPausedE], 0
ret
loc_45991e:
add eax, 3
mov byte ptr [eax + _ZN17CVehicleRecording15bPlaybackPausedE], 0
ret
loc_459929:
add eax, 4
mov byte ptr [eax + _ZN17CVehicleRecording15bPlaybackPausedE], 0
ret
loc_459934:
add eax, 5
mov byte ptr [eax + _ZN17CVehicleRecording15bPlaybackPausedE], 0
ret
loc_45993f:
add eax, 6
mov byte ptr [eax + _ZN17CVehicleRecording15bPlaybackPausedE], 0
ret
loc_45994a:
add eax, 7
loc_45994d:
mov byte ptr [eax + _ZN17CVehicleRecording15bPlaybackPausedE], 0
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
