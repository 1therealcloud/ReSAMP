.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z12CdStreamReadiPvjj:near
extern _Z17CdStreamGetStatusi:near
extern _ZN10CStreaming10ms_channelE:byte
extern _ZN10CStreaming15ms_channelErrorE:byte
extern _ZN10CStreaming19ms_pStreamingBufferE:byte
extern _ZN10CStreaming21ProcessLoadingChannelEi:near
extern _ZN14CLoadingScreen5PauseEv:near
extern _ZN14CLoadingScreen8ContinueEv:near
extern _ZN4CPad15StopPadsShakingEv:near
extern unk_8e4ae4:byte
extern unk_8e4ae8:byte
extern unk_8e4aec:byte
extern unk_8e4af0:byte
public _ZN10CStreaming13RetryLoadFileEi
public loc_4076f4
public loc_407738
public loc_40776b
public loc_40777b
public loc_407784
public loc_407793
public loc_4077a5
public loc_4077b0
.text segment byte public use32 'CODE'
_ZN10CStreaming13RetryLoadFileEi:
push esi
call near ptr _ZN4CPad15StopPadsShakingEv
mov eax, dword ptr ds:[_ZN10CStreaming15ms_channelErrorE]
or esi, 0FFFFFFFFh
cmp eax, esi
je near ptr loc_4077b0
call near ptr _ZN14CLoadingScreen5PauseEv
cmp dword ptr ds:[_ZN10CStreaming15ms_channelErrorE], esi
je near ptr loc_4077b0
push edi
mov edi, dword ptr [esp + 0Ch]
mov esi, edi
imul esi, esi, 098h
loc_4076f4:
mov eax, dword ptr [esi + _ZN10CStreaming10ms_channelE]
sub eax, 0
je short loc_407738
dec eax
je near ptr loc_407784
sub eax, 2
jne short loc_40776b
mov ecx, dword ptr [esi + unk_8e4af0]
inc ecx
push edi
mov dword ptr [esi + unk_8e4af0], ecx
call near ptr _Z17CdStreamGetStatusi
add esp, 4
cmp eax, 0FFh
jne short loc_40777b
push edi
call near ptr _Z17CdStreamGetStatusi
add esp, 4
cmp eax, 0FFh
je short loc_40776b
loc_407738:
mov eax, dword ptr [esi + unk_8e4aec]
mov ecx, dword ptr [esi + unk_8e4ae8]
mov edx, dword ptr [edi*4 + _ZN10CStreaming19ms_pStreamingBufferE]
push eax
push ecx
push edx
push edi
call near ptr _Z12CdStreamReadiPvjj
add esp, 010h
mov dword ptr [esi + _ZN10CStreaming10ms_channelE], 1
mov dword ptr [esi + unk_8e4ae4], 0FFFFFDA8h
loc_40776b:
cmp dword ptr ds:[_ZN10CStreaming15ms_channelErrorE], -1
jne short loc_4076f4
pop edi
pop esi
jmp near ptr _ZN14CLoadingScreen8ContinueEv
loc_40777b:
cmp eax, 0FAh
jne short loc_407738
jmp short loc_40776b
loc_407784:
push edi
call near ptr _ZN10CStreaming21ProcessLoadingChannelEi
add esp, 4
test al, al
jne short loc_407793
jmp short loc_40776b
loc_407793:
cmp dword ptr [esi + _ZN10CStreaming10ms_channelE], 2
jne short loc_4077a5
push edi
call near ptr _ZN10CStreaming21ProcessLoadingChannelEi
add esp, 4
loc_4077a5:
mov dword ptr ds:[_ZN10CStreaming15ms_channelErrorE], 0FFFFFFFFh
pop edi
loc_4077b0:
pop esi
jmp near ptr _ZN14CLoadingScreen8ContinueEv
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
