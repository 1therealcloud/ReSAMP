.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17CVehicleRecording13PlaybackIndexE:byte
extern _ZN17CVehicleRecording15pPlaybackBufferE:byte
extern _ZN17CVehicleRecording16bPlaybackGoingOnE:byte
extern _ZN17CVehicleRecording17RestoreInfoForCarEP8CVehicleP22CVehicleStateEachFrameb:near
extern _ZN17CVehicleRecording18PlaybackBufferSizeE:byte
extern _ZN17CVehicleRecording19PlaybackRunningTimeE:byte
extern _ZN17CVehicleRecording19pVehicleForPlaybackE:byte
extern _ZN17CVehicleRecording9bUseCarAIE:byte
extern fZero:byte
extern unk_858c54:byte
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
public _ZN17CVehicleRecording22SkipForwardInRecordingEP8CVehiclef
public loc_459d20
public loc_459d37
public loc_459d4e
public loc_459d61
public loc_459d74
public loc_459d87
public loc_459d9a
public loc_459dad
public loc_459dc0
public loc_459dce
public loc_459dd1
public loc_459dd6
public loc_459ddb
public loc_459de0
public loc_459de5
public loc_459dea
public loc_459ded
public loc_459e10
public loc_459e64
public loc_459ea2
public loc_459eb2
public loc_459eec
.text segment byte public use32 'CODE'
_ZN17CVehicleRecording22SkipForwardInRecordingEP8CVehiclef:
push ecx
mov eax, dword ptr [esp + 8]
xor ecx, ecx
jmp short loc_459d20
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_459d20:
mov dl, byte ptr [ecx + _ZN17CVehicleRecording16bPlaybackGoingOnE]
test dl, dl
je short loc_459d37
cmp dword ptr [ecx*4 + _ZN17CVehicleRecording19pVehicleForPlaybackE], eax
je near ptr loc_459ded
loc_459d37:
mov dl, byte ptr [ecx + unk_97d6f1]
test dl, dl
je short loc_459d4e
cmp dword ptr [ecx*4 + unk_97d844], eax
je near ptr loc_459dce
loc_459d4e:
mov dl, byte ptr [ecx + unk_97d6f2]
test dl, dl
je short loc_459d61
cmp dword ptr [ecx*4 + unk_97d848], eax
je short loc_459dd1
loc_459d61:
mov dl, byte ptr [ecx + unk_97d6f3]
test dl, dl
je short loc_459d74
cmp dword ptr [ecx*4 + unk_97d84c], eax
je short loc_459dd6
loc_459d74:
mov dl, byte ptr [ecx + unk_97d6f4]
test dl, dl
je short loc_459d87
cmp dword ptr [ecx*4 + unk_97d850], eax
je short loc_459ddb
loc_459d87:
mov dl, byte ptr [ecx + unk_97d6f5]
test dl, dl
je short loc_459d9a
cmp dword ptr [ecx*4 + unk_97d854], eax
je short loc_459de0
loc_459d9a:
mov dl, byte ptr [ecx + unk_97d6f6]
test dl, dl
je short loc_459dad
cmp dword ptr [ecx*4 + unk_97d858], eax
je short loc_459de5
loc_459dad:
mov dl, byte ptr [ecx + unk_97d6f7]
test dl, dl
je short loc_459dc0
cmp dword ptr [ecx*4 + unk_97d85c], eax
je short loc_459dea
loc_459dc0:
add ecx, 8
cmp ecx, 010h
jl near ptr loc_459d20
jmp short loc_459ded
loc_459dce:
inc ecx
jmp short loc_459ded
loc_459dd1:
add ecx, 2
jmp short loc_459ded
loc_459dd6:
add ecx, 3
jmp short loc_459ded
loc_459ddb:
add ecx, 4
jmp short loc_459ded
loc_459de0:
add ecx, 5
jmp short loc_459ded
loc_459de5:
add ecx, 6
jmp short loc_459ded
loc_459dea:
add ecx, 7
loc_459ded:
mov edx, dword ptr [ecx*4 + _ZN17CVehicleRecording13PlaybackIndexE]
fld dword ptr [esp + 0Ch]
push ebx
push esi
mov esi, dword ptr [ecx*4 + _ZN17CVehicleRecording15pPlaybackBufferE]
push edi
lea edi, [ecx*4 + _ZN17CVehicleRecording13PlaybackIndexE]
add edx, esi
jmp short loc_459e10
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_459e10:
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
mov eax, dword ptr [edi]
jne short loc_459e64
mov ebx, dword ptr [ecx*4 + _ZN17CVehicleRecording18PlaybackBufferSizeE]
sub ebx, 020h
cmp eax, ebx
jae short loc_459ea2
lea edx, [eax + 020h]
mov dword ptr [edi], edx
fld dword ptr [esi + eax*1 + 018h]
fsub dword ptr [edx + esi*1 + 018h]
add edx, esi
fld dword ptr [esi + eax*1 + 014h]
fsub dword ptr [edx + 014h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
fsubp st(1), st(0)
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jp short loc_459e10
jmp short loc_459ea2
loc_459e64:
cmp eax, 020h
jbe short loc_459ea2
lea edx, [eax - 020h]
mov dword ptr [edi], edx
fld dword ptr [esi + eax*1 + 018h]
fsub dword ptr [edx + esi*1 + 018h]
add edx, esi
fld dword ptr [esi + eax*1 + 014h]
fsub dword ptr [edx + 014h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
faddp st(1), st(0)
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 1
jne near ptr loc_459e10
loc_459ea2:
mov eax, dword ptr [edx]
fstp st(0)
test eax, eax
fild dword ptr [edx]
jge short loc_459eb2
fadd dword ptr ds:[unk_858c54]
loc_459eb2:
mov al, byte ptr [ecx + _ZN17CVehicleRecording9bUseCarAIE]
fstp dword ptr [ecx*4 + _ZN17CVehicleRecording19PlaybackRunningTimeE]
test al, al
je short loc_459eec
mov edx, dword ptr [ecx*4 + _ZN17CVehicleRecording19pVehicleForPlaybackE]
lea ebx, [ecx*4 + _ZN17CVehicleRecording19pVehicleForPlaybackE]
mov ecx, dword ptr [edi]
push 0
add ecx, esi
push ecx
push edx
call near ptr _ZN17CVehicleRecording17RestoreInfoForCarEP8CVehicleP22CVehicleStateEachFrameb
mov ebx, dword ptr [ebx]
mov eax, dword ptr [ebx]
add esp, 0Ch
push 0
mov ecx, ebx
call dword ptr [eax + 05Ch]
loc_459eec:
pop edi
pop esi
pop ebx
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
