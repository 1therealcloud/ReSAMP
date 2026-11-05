.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17CVehicleRecording14StreamingArrayE:byte
extern _ZN17CVehicleRecording16NumPlayBackFilesE:byte
extern aCarrecD:byte
extern aCarrecD_0:byte
extern sscanf:near
extern unk_97d884:byte
public _ZN17CVehicleRecording21RegisterRecordingFileEPKc
public loc_459fb8
.text segment byte public use32 'CODE'
_ZN17CVehicleRecording21RegisterRecordingFileEPKc:
push ecx
push esi
mov esi, dword ptr [esp + 0Ch]
lea eax, [esp + 4]
push eax
push offset aCarrecD
push esi
mov dword ptr [esp + 010h], 0352h
call near ptr sscanf
add esp, 0Ch
test eax, eax
jne short loc_459fb8
lea ecx, [esp + 4]
push ecx
push offset aCarrecD_0
push esi
call near ptr sscanf
add esp, 0Ch
loc_459fb8:
mov ecx, dword ptr ds:[_ZN17CVehicleRecording16NumPlayBackFilesE]
mov edx, dword ptr [esp + 4]
mov eax, ecx
shl eax, 4
mov dword ptr [eax + _ZN17CVehicleRecording14StreamingArrayE], edx
inc ecx
mov dword ptr [eax + unk_97d884], 0
mov dword ptr ds:[_ZN17CVehicleRecording16NumPlayBackFilesE], ecx
lea eax, [ecx - 1]
pop esi
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
