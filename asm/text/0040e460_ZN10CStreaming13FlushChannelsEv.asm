.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z12CdStreamSynci:near
extern _ZN10CStreaming10ms_channelE:byte
extern _ZN10CStreaming21ProcessLoadingChannelEi:near
extern unk_8e4ae4:byte
extern unk_8e4b78:byte
extern unk_8e4b7c:byte
public _ZN10CStreaming13FlushChannelsEv
public loc_40e473
public loc_40e497
public loc_40e4aa
public loc_40e4ce
public loc_40e4df
.text segment byte public use32 'CODE'
_ZN10CStreaming13FlushChannelsEv:
cmp dword ptr ds:[unk_8e4b78], 2
jne short loc_40e473
push 1
call near ptr _ZN10CStreaming21ProcessLoadingChannelEi
add esp, 4
loc_40e473:
cmp dword ptr ds:[_ZN10CStreaming10ms_channelE], 1
jne short loc_40e497
push 0
call near ptr _Z12CdStreamSynci
push 0
mov dword ptr ds:[unk_8e4ae4], 064h
call near ptr _ZN10CStreaming21ProcessLoadingChannelEi
add esp, 8
loc_40e497:
cmp dword ptr ds:[_ZN10CStreaming10ms_channelE], 2
jne short loc_40e4aa
push 0
call near ptr _ZN10CStreaming21ProcessLoadingChannelEi
add esp, 4
loc_40e4aa:
cmp dword ptr ds:[unk_8e4b78], 1
jne short loc_40e4ce
push 1
call near ptr _Z12CdStreamSynci
push 1
mov dword ptr ds:[unk_8e4b7c], 064h
call near ptr _ZN10CStreaming21ProcessLoadingChannelEi
add esp, 8
loc_40e4ce:
cmp dword ptr ds:[unk_8e4b78], 2
jne short loc_40e4df
push 1
call near ptr _ZN10CStreaming21ProcessLoadingChannelEi
pop ecx
loc_40e4df:
ret
.text ends
end
