.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17CVehicleRecording14StreamingArrayE:byte
extern _ZN17CVehicleRecording16NumPlayBackFilesE:byte
public _ZN17CVehicleRecording27FindIndexWithFileNameNumberEi
public loc_45a006
public loc_45a012
public loc_45a014
.text segment byte public use32 'CODE'
_ZN17CVehicleRecording27FindIndexWithFileNameNumberEi:
mov edx, dword ptr ds:[_ZN17CVehicleRecording16NumPlayBackFilesE]
push esi
xor eax, eax
test edx, edx
jle short loc_45a012
mov esi, dword ptr [esp + 8]
mov ecx, offset _ZN17CVehicleRecording14StreamingArrayE
loc_45a006:
cmp dword ptr [ecx], esi
je short loc_45a014
inc eax
add ecx, 010h
cmp eax, edx
jl short loc_45a006
loc_45a012:
xor eax, eax
loc_45a014:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
