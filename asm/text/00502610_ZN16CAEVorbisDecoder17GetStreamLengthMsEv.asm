.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ftol2:near
extern ov_time_total:near
extern unk_85a318:byte
public _ZN16CAEVorbisDecoder17GetStreamLengthMsEv
public loc_50261d
.text segment byte public use32 'CODE'
_ZN16CAEVorbisDecoder17GetStreamLengthMsEv:
mov al, byte ptr [ecx + 01Ch]
test al, al
jne short loc_50261d
mov eax, 0FFFFFFFFh
ret
loc_50261d:
mov eax, dword ptr [ecx + 018h]
push -1
push eax
call near ptr ov_time_total
fmul qword ptr ds:[unk_85a318]
add esp, 8
jmp near ptr __ftol2
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
