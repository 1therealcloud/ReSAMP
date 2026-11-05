.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17CVehicleRecording13PlaybackIndexE:byte
extern _ZN17CVehicleRecording15pPlaybackBufferE:byte
extern _ZN17CVehicleRecording18PlaybackBufferSizeE:byte
public _ZN17CVehicleRecording33SetRecordingToPointClosestToCoorsEi7CVector
public loc_45a208
public loc_45a262
public loc_45a264
public loc_45a26e
.text segment byte public use32 'CODE'
_ZN17CVehicleRecording33SetRecordingToPointClosestToCoorsEi7CVector:
sub esp, 01Ch
push esi
push edi
mov edi, dword ptr [esp + 028h]
mov esi, dword ptr [edi*4 + _ZN17CVehicleRecording18PlaybackBufferSizeE]
xor ecx, ecx
test esi, esi
mov dword ptr [esp + 8], 0497423FEh
jle short loc_45a26e
mov edx, dword ptr [edi*4 + _ZN17CVehicleRecording15pPlaybackBufferE]
add edx, 018h
loc_45a208:
fld dword ptr [edx - 4]
fld dword ptr [edx]
fld dword ptr [edx + 4]
fstp dword ptr [esp + 020h]
fld dword ptr [esp + 02Ch]
fsub st(0), st(2)
fstp dword ptr [esp + 0Ch]
fld dword ptr [esp + 030h]
fsub st(0), st(1)
fstp st(2)
fstp st(0)
fld dword ptr [esp + 034h]
fsub dword ptr [esp + 020h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld dword ptr [esp + 0Ch]
fmul dword ptr [esp + 0Ch]
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
fcom dword ptr [esp + 8]
fnstsw ax
test ah, 5
jp short loc_45a262
fstp dword ptr [esp + 8]
mov dword ptr [edi*4 + _ZN17CVehicleRecording13PlaybackIndexE], ecx
jmp short loc_45a264
loc_45a262:
fstp st(0)
loc_45a264:
add ecx, 020h
add edx, 020h
cmp ecx, esi
jl short loc_45a208
loc_45a26e:
pop edi
pop esi
add esp, 01Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
