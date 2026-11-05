.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ftol2:near
extern ov_time_tell:near
extern unk_85a318:byte
public _ZN16CAEVorbisDecoder19GetStreamPlayTimeMsEv
public loc_50264d
.text segment byte public use32 'CODE'
_ZN16CAEVorbisDecoder19GetStreamPlayTimeMsEv:
mov al, byte ptr [ecx + 01Ch]
test al, al
jne short loc_50264d
mov eax, 0FFFFFFFFh
ret
loc_50264d:
mov eax, dword ptr [ecx + 018h]
push eax
call near ptr ov_time_tell
fmul qword ptr ds:[unk_85a318]
add esp, 4
jmp near ptr __ftol2
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
