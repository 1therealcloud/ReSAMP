.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17CVehicleRecording13PlaybackSpeedE:byte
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
public _ZN17CVehicleRecording16SetPlaybackSpeedEP8CVehiclef
public loc_459666
public loc_45967d
public loc_459690
public loc_4596a3
public loc_4596b6
public loc_4596c9
public loc_4596dc
public loc_4596ef
public loc_459702
public loc_45970f
public loc_459712
public loc_459717
public loc_45971c
public loc_459721
public loc_459726
public loc_45972b
public loc_45972e
public loc_45973e
.text segment byte public use32 'CODE'
_ZN17CVehicleRecording16SetPlaybackSpeedEP8CVehiclef:
mov ecx, dword ptr [esp + 4]
xor eax, eax
loc_459666:
mov dl, byte ptr [eax + _ZN17CVehicleRecording16bPlaybackGoingOnE]
test dl, dl
je short loc_45967d
cmp dword ptr [eax*4 + _ZN17CVehicleRecording19pVehicleForPlaybackE], ecx
je near ptr loc_45972e
loc_45967d:
mov dl, byte ptr [eax + unk_97d6f1]
test dl, dl
je short loc_459690
cmp dword ptr [eax*4 + unk_97d844], ecx
je short loc_45970f
loc_459690:
mov dl, byte ptr [eax + unk_97d6f2]
test dl, dl
je short loc_4596a3
cmp dword ptr [eax*4 + unk_97d848], ecx
je short loc_459712
loc_4596a3:
mov dl, byte ptr [eax + unk_97d6f3]
test dl, dl
je short loc_4596b6
cmp dword ptr [eax*4 + unk_97d84c], ecx
je short loc_459717
loc_4596b6:
mov dl, byte ptr [eax + unk_97d6f4]
test dl, dl
je short loc_4596c9
cmp dword ptr [eax*4 + unk_97d850], ecx
je short loc_45971c
loc_4596c9:
mov dl, byte ptr [eax + unk_97d6f5]
test dl, dl
je short loc_4596dc
cmp dword ptr [eax*4 + unk_97d854], ecx
je short loc_459721
loc_4596dc:
mov dl, byte ptr [eax + unk_97d6f6]
test dl, dl
je short loc_4596ef
cmp dword ptr [eax*4 + unk_97d858], ecx
je short loc_459726
loc_4596ef:
mov dl, byte ptr [eax + unk_97d6f7]
test dl, dl
je short loc_459702
cmp dword ptr [eax*4 + unk_97d85c], ecx
je short loc_45972b
loc_459702:
add eax, 8
cmp eax, 010h
jl near ptr loc_459666
ret
loc_45970f:
inc eax
jmp short loc_45972e
loc_459712:
add eax, 2
jmp short loc_45972e
loc_459717:
add eax, 3
jmp short loc_45972e
loc_45971c:
add eax, 4
jmp short loc_45972e
loc_459721:
add eax, 5
jmp short loc_45972e
loc_459726:
add eax, 6
jmp short loc_45972e
loc_45972b:
add eax, 7
loc_45972e:
cmp eax, 010h
jge short loc_45973e
fld dword ptr [esp + 8]
fstp dword ptr [eax*4 + _ZN17CVehicleRecording13PlaybackSpeedE]
loc_45973e:
ret
db 090h
.text ends
end
