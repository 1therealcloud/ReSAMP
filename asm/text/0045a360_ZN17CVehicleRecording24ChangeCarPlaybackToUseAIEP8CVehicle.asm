.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17CVehicleRecording16bPlaybackGoingOnE:byte
extern _ZN17CVehicleRecording19pVehicleForPlaybackE:byte
extern _ZN17CVehicleRecording33SetRecordingToPointClosestToCoorsEi7CVector:near
extern _ZN17CVehicleRecording9bUseCarAIE:byte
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
public _ZN17CVehicleRecording24ChangeCarPlaybackToUseAIEP8CVehicle
public loc_45a370
public loc_45a387
public loc_45a39e
public loc_45a3b1
public loc_45a3c4
public loc_45a3d7
public loc_45a3ea
public loc_45a3fd
public loc_45a410
public loc_45a41e
public loc_45a421
public loc_45a426
public loc_45a42b
public loc_45a430
public loc_45a435
public loc_45a43a
public loc_45a43d
public loc_45a457
public loc_45a45a
.text segment byte public use32 'CODE'
_ZN17CVehicleRecording24ChangeCarPlaybackToUseAIEP8CVehicle:
push esi
mov esi, dword ptr [esp + 8]
push edi
xor eax, eax
jmp short loc_45a370
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_45a370:
mov cl, byte ptr [eax + _ZN17CVehicleRecording16bPlaybackGoingOnE]
test cl, cl
je short loc_45a387
cmp dword ptr [eax*4 + _ZN17CVehicleRecording19pVehicleForPlaybackE], esi
je near ptr loc_45a43d
loc_45a387:
mov cl, byte ptr [eax + unk_97d6f1]
test cl, cl
je short loc_45a39e
cmp dword ptr [eax*4 + unk_97d844], esi
je near ptr loc_45a41e
loc_45a39e:
mov cl, byte ptr [eax + unk_97d6f2]
test cl, cl
je short loc_45a3b1
cmp dword ptr [eax*4 + unk_97d848], esi
je short loc_45a421
loc_45a3b1:
mov cl, byte ptr [eax + unk_97d6f3]
test cl, cl
je short loc_45a3c4
cmp dword ptr [eax*4 + unk_97d84c], esi
je short loc_45a426
loc_45a3c4:
mov cl, byte ptr [eax + unk_97d6f4]
test cl, cl
je short loc_45a3d7
cmp dword ptr [eax*4 + unk_97d850], esi
je short loc_45a42b
loc_45a3d7:
mov cl, byte ptr [eax + unk_97d6f5]
test cl, cl
je short loc_45a3ea
cmp dword ptr [eax*4 + unk_97d854], esi
je short loc_45a430
loc_45a3ea:
mov cl, byte ptr [eax + unk_97d6f6]
test cl, cl
je short loc_45a3fd
cmp dword ptr [eax*4 + unk_97d858], esi
je short loc_45a435
loc_45a3fd:
mov cl, byte ptr [eax + unk_97d6f7]
test cl, cl
je short loc_45a410
cmp dword ptr [eax*4 + unk_97d85c], esi
je short loc_45a43a
loc_45a410:
add eax, 8
cmp eax, 010h
jl near ptr loc_45a370
jmp short loc_45a43d
loc_45a41e:
inc eax
jmp short loc_45a43d
loc_45a421:
add eax, 2
jmp short loc_45a43d
loc_45a426:
add eax, 3
jmp short loc_45a43d
loc_45a42b:
add eax, 4
jmp short loc_45a43d
loc_45a430:
add eax, 5
jmp short loc_45a43d
loc_45a435:
add eax, 6
jmp short loc_45a43d
loc_45a43a:
add eax, 7
loc_45a43d:
mov byte ptr [eax + _ZN17CVehicleRecording9bUseCarAIE], 1
mov ecx, dword ptr [esi + 014h]
test ecx, ecx
mov byte ptr [esi + 03BAh], 022h
je short loc_45a457
add ecx, 030h
jmp short loc_45a45a
loc_45a457:
lea ecx, [esi + 4]
loc_45a45a:
mov edi, dword ptr [ecx]
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], edi
mov edi, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [edx + 4], edi
push eax
mov dword ptr [edx + 8], ecx
call near ptr _ZN17CVehicleRecording33SetRecordingToPointClosestToCoorsEi7CVector
mov eax, dword ptr [esi + 040h]
mov edx, dword ptr [esi]
add esp, 010h
and eax, 0FFFFFFFBh
push 0
mov ecx, esi
mov dword ptr [esi + 040h], eax
call dword ptr [edx + 05Ch]
mov al, byte ptr [esi + 036h]
and al, 7
or al, 018h
pop edi
mov byte ptr [esi + 036h], al
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
