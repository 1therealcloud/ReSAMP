.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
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
public _ZN17CVehicleRecording22IsPlaybackPausedForCarEP8CVehicle
public loc_4595a6
public loc_4595bd
public loc_4595d0
public loc_4595e3
public loc_4595f6
public loc_459609
public loc_45961c
public loc_45962f
public loc_459642
public loc_45964e
.text segment byte public use32 'CODE'
_ZN17CVehicleRecording22IsPlaybackPausedForCarEP8CVehicle:
mov ecx, dword ptr [esp + 4]
xor eax, eax
loc_4595a6:
mov dl, byte ptr [eax + _ZN17CVehicleRecording16bPlaybackGoingOnE]
test dl, dl
je short loc_4595bd
cmp dword ptr [eax*4 + _ZN17CVehicleRecording19pVehicleForPlaybackE], ecx
je near ptr loc_45964e
loc_4595bd:
mov dl, byte ptr [eax + unk_97d6f1]
test dl, dl
je short loc_4595d0
cmp dword ptr [eax*4 + unk_97d844], ecx
je short loc_45964e
loc_4595d0:
mov dl, byte ptr [eax + unk_97d6f2]
test dl, dl
je short loc_4595e3
cmp dword ptr [eax*4 + unk_97d848], ecx
je short loc_45964e
loc_4595e3:
mov dl, byte ptr [eax + unk_97d6f3]
test dl, dl
je short loc_4595f6
cmp dword ptr [eax*4 + unk_97d84c], ecx
je short loc_45964e
loc_4595f6:
mov dl, byte ptr [eax + unk_97d6f4]
test dl, dl
je short loc_459609
cmp dword ptr [eax*4 + unk_97d850], ecx
je short loc_45964e
loc_459609:
mov dl, byte ptr [eax + unk_97d6f5]
test dl, dl
je short loc_45961c
cmp dword ptr [eax*4 + unk_97d854], ecx
je short loc_45964e
loc_45961c:
mov dl, byte ptr [eax + unk_97d6f6]
test dl, dl
je short loc_45962f
cmp dword ptr [eax*4 + unk_97d858], ecx
je short loc_45964e
loc_45962f:
mov dl, byte ptr [eax + unk_97d6f7]
test dl, dl
je short loc_459642
cmp dword ptr [eax*4 + unk_97d85c], ecx
je short loc_45964e
loc_459642:
add eax, 8
cmp eax, 010h
jl near ptr loc_4595a6
loc_45964e:
xor al, al
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
