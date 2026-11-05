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
public _ZN17CVehicleRecording23IsPlaybackGoingOnForCarEP8CVehicle
public loc_4594c6
public loc_4594dd
public loc_4594f4
public loc_459507
public loc_45951a
public loc_45952d
public loc_459540
public loc_459553
public loc_459566
public loc_459572
public loc_459575
public loc_459578
public loc_45957d
public loc_459582
public loc_459587
public loc_45958c
public loc_459591
public loc_459594
.text segment byte public use32 'CODE'
_ZN17CVehicleRecording23IsPlaybackGoingOnForCarEP8CVehicle:
mov ecx, dword ptr [esp + 4]
xor eax, eax
loc_4594c6:
mov dl, byte ptr [eax + _ZN17CVehicleRecording16bPlaybackGoingOnE]
test dl, dl
je short loc_4594dd
cmp dword ptr [eax*4 + _ZN17CVehicleRecording19pVehicleForPlaybackE], ecx
je near ptr loc_459594
loc_4594dd:
mov dl, byte ptr [eax + unk_97d6f1]
test dl, dl
je short loc_4594f4
cmp dword ptr [eax*4 + unk_97d844], ecx
je near ptr loc_459575
loc_4594f4:
mov dl, byte ptr [eax + unk_97d6f2]
test dl, dl
je short loc_459507
cmp dword ptr [eax*4 + unk_97d848], ecx
je short loc_459578
loc_459507:
mov dl, byte ptr [eax + unk_97d6f3]
test dl, dl
je short loc_45951a
cmp dword ptr [eax*4 + unk_97d84c], ecx
je short loc_45957d
loc_45951a:
mov dl, byte ptr [eax + unk_97d6f4]
test dl, dl
je short loc_45952d
cmp dword ptr [eax*4 + unk_97d850], ecx
je short loc_459582
loc_45952d:
mov dl, byte ptr [eax + unk_97d6f5]
test dl, dl
je short loc_459540
cmp dword ptr [eax*4 + unk_97d854], ecx
je short loc_459587
loc_459540:
mov dl, byte ptr [eax + unk_97d6f6]
test dl, dl
je short loc_459553
cmp dword ptr [eax*4 + unk_97d858], ecx
je short loc_45958c
loc_459553:
mov dl, byte ptr [eax + unk_97d6f7]
test dl, dl
je short loc_459566
cmp dword ptr [eax*4 + unk_97d85c], ecx
je short loc_459591
loc_459566:
add eax, 8
cmp eax, 010h
jl near ptr loc_4594c6
loc_459572:
xor al, al
ret
loc_459575:
inc eax
jmp short loc_459594
loc_459578:
add eax, 2
jmp short loc_459594
loc_45957d:
add eax, 3
jmp short loc_459594
loc_459582:
add eax, 4
jmp short loc_459594
loc_459587:
add eax, 5
jmp short loc_459594
loc_45958c:
add eax, 6
jmp short loc_459594
loc_459591:
add eax, 7
loc_459594:
cmp eax, 010h
jge short loc_459572
mov al, 1
ret
db 090h,090h,090h,090h
.text ends
end
