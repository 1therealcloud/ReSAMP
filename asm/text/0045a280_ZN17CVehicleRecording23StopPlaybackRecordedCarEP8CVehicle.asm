.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17CVehicleRecording16bPlaybackGoingOnE:byte
extern _ZN17CVehicleRecording19pVehicleForPlaybackE:byte
extern _ZN17CVehicleRecording21StopPlaybackWithIndexEi:near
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
public _ZN17CVehicleRecording23StopPlaybackRecordedCarEP8CVehicle
public loc_45a286
public loc_45a29d
public loc_45a2b0
public loc_45a2c3
public loc_45a2d6
public loc_45a2e9
public loc_45a2fc
public loc_45a30f
public loc_45a322
public loc_45a32e
public loc_45a32f
public loc_45a332
public loc_45a337
public loc_45a33c
public loc_45a341
public loc_45a346
public loc_45a34b
public loc_45a34e
.text segment byte public use32 'CODE'
_ZN17CVehicleRecording23StopPlaybackRecordedCarEP8CVehicle:
mov ecx, dword ptr [esp + 4]
xor eax, eax
loc_45a286:
mov dl, byte ptr [eax + _ZN17CVehicleRecording16bPlaybackGoingOnE]
test dl, dl
je short loc_45a29d
cmp dword ptr [eax*4 + _ZN17CVehicleRecording19pVehicleForPlaybackE], ecx
je near ptr loc_45a34e
loc_45a29d:
mov dl, byte ptr [eax + unk_97d6f1]
test dl, dl
je short loc_45a2b0
cmp dword ptr [eax*4 + unk_97d844], ecx
je short loc_45a32f
loc_45a2b0:
mov dl, byte ptr [eax + unk_97d6f2]
test dl, dl
je short loc_45a2c3
cmp dword ptr [eax*4 + unk_97d848], ecx
je short loc_45a332
loc_45a2c3:
mov dl, byte ptr [eax + unk_97d6f3]
test dl, dl
je short loc_45a2d6
cmp dword ptr [eax*4 + unk_97d84c], ecx
je short loc_45a337
loc_45a2d6:
mov dl, byte ptr [eax + unk_97d6f4]
test dl, dl
je short loc_45a2e9
cmp dword ptr [eax*4 + unk_97d850], ecx
je short loc_45a33c
loc_45a2e9:
mov dl, byte ptr [eax + unk_97d6f5]
test dl, dl
je short loc_45a2fc
cmp dword ptr [eax*4 + unk_97d854], ecx
je short loc_45a341
loc_45a2fc:
mov dl, byte ptr [eax + unk_97d6f6]
test dl, dl
je short loc_45a30f
cmp dword ptr [eax*4 + unk_97d858], ecx
je short loc_45a346
loc_45a30f:
mov dl, byte ptr [eax + unk_97d6f7]
test dl, dl
je short loc_45a322
cmp dword ptr [eax*4 + unk_97d85c], ecx
je short loc_45a34b
loc_45a322:
add eax, 8
cmp eax, 010h
jl near ptr loc_45a286
loc_45a32e:
ret
loc_45a32f:
inc eax
jmp short loc_45a34e
loc_45a332:
add eax, 2
jmp short loc_45a34e
loc_45a337:
add eax, 3
jmp short loc_45a34e
loc_45a33c:
add eax, 4
jmp short loc_45a34e
loc_45a341:
add eax, 5
jmp short loc_45a34e
loc_45a346:
add eax, 6
jmp short loc_45a34e
loc_45a34b:
add eax, 7
loc_45a34e:
cmp eax, 010h
jge short loc_45a32e
mov dword ptr [esp + 4], eax
jmp near ptr _ZN17CVehicleRecording21StopPlaybackWithIndexEi
db 090h,090h,090h,090h
.text ends
end
