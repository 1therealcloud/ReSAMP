.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17CVehicleRecording14StreamingArrayE:byte
extern _ZN17CVehicleRecording16NumPlayBackFilesE:byte
extern unk_97d884:byte
public _ZN17CVehicleRecording26HasRecordingFileBeenLoadedEi
public loc_45a076
public loc_45a082
public loc_45a084
.text segment byte public use32 'CODE'
_ZN17CVehicleRecording26HasRecordingFileBeenLoadedEi:
mov edx, dword ptr ds:[_ZN17CVehicleRecording16NumPlayBackFilesE]
push esi
xor eax, eax
test edx, edx
jle short loc_45a082
mov esi, dword ptr [esp + 8]
mov ecx, offset _ZN17CVehicleRecording14StreamingArrayE
loc_45a076:
cmp dword ptr [ecx], esi
je short loc_45a084
inc eax
add ecx, 010h
cmp eax, edx
jl short loc_45a076
loc_45a082:
xor eax, eax
loc_45a084:
shl eax, 4
mov edx, dword ptr [eax + unk_97d884]
xor ecx, ecx
test edx, edx
setne cl
mov al, cl
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
