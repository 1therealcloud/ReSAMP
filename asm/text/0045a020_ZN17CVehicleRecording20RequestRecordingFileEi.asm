.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CStreaming12RequestModelEii:near
extern _ZN17CVehicleRecording14StreamingArrayE:byte
extern _ZN17CVehicleRecording16NumPlayBackFilesE:byte
public _ZN17CVehicleRecording20RequestRecordingFileEi
public loc_45a036
public loc_45a042
public loc_45a044
.text segment byte public use32 'CODE'
_ZN17CVehicleRecording20RequestRecordingFileEi:
mov edx, dword ptr ds:[_ZN17CVehicleRecording16NumPlayBackFilesE]
push esi
xor eax, eax
test edx, edx
jle short loc_45a042
mov esi, dword ptr [esp + 8]
mov ecx, offset _ZN17CVehicleRecording14StreamingArrayE
loc_45a036:
cmp dword ptr [ecx], esi
je short loc_45a044
inc eax
add ecx, 010h
cmp eax, edx
jl short loc_45a036
loc_45a042:
xor eax, eax
loc_45a044:
add eax, 0649Bh
push 0Ch
push eax
call near ptr _ZN10CStreaming12RequestModelEii
add esp, 8
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
