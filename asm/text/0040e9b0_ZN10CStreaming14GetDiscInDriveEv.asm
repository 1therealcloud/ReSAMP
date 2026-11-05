.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z12CdStreamReadiPvjj:near
extern _Z12CdStreamSynci:near
extern _Z17CdStreamGetStatusi:near
extern _ZN10CStreaming10ms_channelE:byte
extern _ZN10CStreaming19ms_pStreamingBufferE:byte
extern _ZN10CStreaming21ProcessLoadingChannelEi:near
public _ZN10CStreaming14GetDiscInDriveEv
public loc_40e9d8
public loc_40e9eb
public loc_40e9f4
.text segment byte public use32 'CODE'
_ZN10CStreaming14GetDiscInDriveEv:
push esi
push 0
call near ptr _Z17CdStreamGetStatusi
mov esi, eax
mov eax, dword ptr ds:[_ZN10CStreaming10ms_channelE]
add esp, 4
cmp eax, 1
jne short loc_40e9d8
push 0
call near ptr _Z12CdStreamSynci
push 0
call near ptr _ZN10CStreaming21ProcessLoadingChannelEi
add esp, 8
loc_40e9d8:
cmp dword ptr ds:[_ZN10CStreaming10ms_channelE], 2
jne short loc_40e9eb
push 0
call near ptr _ZN10CStreaming21ProcessLoadingChannelEi
add esp, 4
loc_40e9eb:
test esi, esi
pop esi
je short loc_40e9f4
or eax, 0FFFFFFFFh
ret
loc_40e9f4:
mov eax, dword ptr ds:[_ZN10CStreaming19ms_pStreamingBufferE]
push 1
push 0
push eax
push 0
call near ptr _Z12CdStreamReadiPvjj
add esp, 010h
xor eax, eax
ret
db 090h,090h,090h,090h,090h
.text ends
end
