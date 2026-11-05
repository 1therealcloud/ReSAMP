.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CurrentChannel:byte
extern _ZN10CStreaming10ms_channelE:byte
extern _ZN10CStreaming18RequestModelStreamEi:near
extern _ZN10CStreaming19ms_bLoadingBigModelE:byte
extern _ZN10CStreaming21ProcessLoadingChannelEi:near
extern unk_8e4b78:byte
public _ZN10CStreaming19LoadRequestedModelsEv
public loc_40e3b2
public loc_40e3b7
public loc_40e3d7
public loc_40e40a
public loc_40e434
public loc_40e452
.text segment byte public use32 'CODE'
_ZN10CStreaming19LoadRequestedModelsEv:
mov al, byte ptr ds:[_ZN10CStreaming19ms_bLoadingBigModelE]
test al, al
je short loc_40e3b2
xor eax, eax
mov dword ptr ds:[CurrentChannel], eax
jmp short loc_40e3b7
loc_40e3b2:
mov eax, dword ptr ds:[CurrentChannel]
loc_40e3b7:
mov ecx, eax
imul ecx, ecx, 098h
mov edx, dword ptr [ecx + _ZN10CStreaming10ms_channelE]
test edx, edx
je short loc_40e3d7
push eax
call near ptr _ZN10CStreaming21ProcessLoadingChannelEi
mov eax, dword ptr ds:[CurrentChannel]
add esp, 4
loc_40e3d7:
mov cl, byte ptr ds:[_ZN10CStreaming19ms_bLoadingBigModelE]
test cl, cl
jne short loc_40e434
mov edx, eax
imul edx, edx, 098h
mov ecx, offset unk_8e4b78
sub ecx, edx
cmp dword ptr [ecx], 0
jne short loc_40e40a
mov edx, 1
sub edx, eax
push edx
call near ptr _ZN10CStreaming18RequestModelStreamEi
mov eax, dword ptr ds:[CurrentChannel]
add esp, 4
loc_40e40a:
mov ecx, eax
imul ecx, ecx, 098h
mov edx, dword ptr [ecx + _ZN10CStreaming10ms_channelE]
test edx, edx
jne short loc_40e434
mov cl, byte ptr ds:[_ZN10CStreaming19ms_bLoadingBigModelE]
test cl, cl
jne short loc_40e434
push eax
call near ptr _ZN10CStreaming18RequestModelStreamEi
mov eax, dword ptr ds:[CurrentChannel]
add esp, 4
loc_40e434:
mov edx, eax
imul edx, edx, 098h
cmp dword ptr [edx + _ZN10CStreaming10ms_channelE], 2
je short loc_40e452
mov ecx, 1
sub ecx, eax
mov dword ptr ds:[CurrentChannel], ecx
loc_40e452:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
