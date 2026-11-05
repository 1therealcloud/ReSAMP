.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z12CdStreamSynci:near
extern _ZN10CStreaming10ms_channelE:byte
extern _ZN10CStreaming13FlushChannelsEv:near
extern _ZN10CStreaming18RequestModelStreamEi:near
extern _ZN10CStreaming19ms_bLoadingBigModelE:byte
extern _ZN10CStreaming20ms_pEndRequestedListE:byte
extern _ZN10CStreaming21ProcessLoadingChannelEi:near
extern _ZN10CStreaming21ms_numModelsRequestedE:byte
extern _ZN10CStreaming22ms_pStartRequestedListE:byte
extern _ZN14CStreamingInfo13ms_pArrayBaseE:byte
extern unk_8e4ae4:byte
extern unk_8e4b78:byte
extern unk_8e4ba0:byte
extern unk_965538:byte
public _ZN10CStreaming22LoadAllRequestedModelsEb
public loc_40ea41
public loc_40ea54
public loc_40ea63
public loc_40ea81
public loc_40ea94
public loc_40eab9
public loc_40eadf
public loc_40eaf0
public loc_40eb15
public loc_40eb31
public loc_40eb43
public loc_40eb52
public loc_40eb60
.text segment byte public use32 'CODE'
_ZN10CStreaming22LoadAllRequestedModelsEb:
mov al, byte ptr ds:[unk_965538]
push esi
xor esi, esi
test al, al
jne near ptr loc_40eb60
push ebx
push edi
mov byte ptr ds:[unk_965538], 1
call near ptr _ZN10CStreaming13FlushChannelsEv
mov eax, dword ptr ds:[_ZN10CStreaming21ms_numModelsRequestedE]
add eax, eax
cmp eax, 0Ah
mov ebx, 0Ah
jl short loc_40ea41
mov ebx, eax
loc_40ea41:
mov eax, dword ptr ds:[_ZN10CStreaming20ms_pEndRequestedListE]
mov ax, word ptr [eax + 2]
db 066h,03Dh,0FFh,0FFh ; cmp ax, 0xffff
jne short loc_40ea54
xor eax, eax
jmp short loc_40ea63
loc_40ea54:
mov edx, dword ptr ds:[_ZN14CStreamingInfo13ms_pArrayBaseE]
movsx eax, ax
lea ecx, [eax + eax*4]
lea eax, [edx + ecx*4]
loc_40ea63:
cmp eax, dword ptr ds:[_ZN10CStreaming22ms_pStartRequestedListE]
jne short loc_40ea81
mov eax, dword ptr ds:[_ZN10CStreaming10ms_channelE]
test eax, eax
jne short loc_40ea81
mov eax, dword ptr ds:[unk_8e4b78]
test eax, eax
je near ptr loc_40eb52
loc_40ea81:
test ebx, ebx
jle near ptr loc_40eb52
mov al, byte ptr ds:[_ZN10CStreaming19ms_bLoadingBigModelE]
test al, al
je short loc_40ea94
xor esi, esi
loc_40ea94:
mov edi, esi
imul edi, edi, 098h
mov eax, dword ptr [edi + _ZN10CStreaming10ms_channelE]
test eax, eax
je short loc_40eab9
push esi
call near ptr _Z12CdStreamSynci
add esp, 4
mov dword ptr [edi + unk_8e4ae4], 064h
loc_40eab9:
cmp dword ptr [edi + _ZN10CStreaming10ms_channelE], 1
jne short loc_40eadf
push esi
call near ptr _ZN10CStreaming21ProcessLoadingChannelEi
mov eax, dword ptr [edi + _ZN10CStreaming10ms_channelE]
add esp, 4
cmp eax, 2
jne short loc_40eadf
push esi
call near ptr _ZN10CStreaming21ProcessLoadingChannelEi
add esp, 4
loc_40eadf:
mov al, byte ptr [esp + 010h]
test al, al
je short loc_40eaf0
mov eax, dword ptr ds:[unk_8e4ba0]
test eax, eax
je short loc_40eb52
loc_40eaf0:
mov al, byte ptr ds:[_ZN10CStreaming19ms_bLoadingBigModelE]
test al, al
jne short loc_40eb31
mov eax, offset unk_8e4b78
sub eax, edi
cmp dword ptr [eax], 0
jne short loc_40eb15
mov ecx, 1
sub ecx, esi
push ecx
call near ptr _ZN10CStreaming18RequestModelStreamEi
add esp, 4
loc_40eb15:
mov eax, dword ptr [edi + _ZN10CStreaming10ms_channelE]
test eax, eax
jne short loc_40eb31
mov al, byte ptr ds:[_ZN10CStreaming19ms_bLoadingBigModelE]
test al, al
jne short loc_40eb31
push esi
call near ptr _ZN10CStreaming18RequestModelStreamEi
add esp, 4
loc_40eb31:
mov eax, dword ptr ds:[_ZN10CStreaming10ms_channelE]
test eax, eax
jne short loc_40eb43
mov eax, dword ptr ds:[unk_8e4b78]
test eax, eax
je short loc_40eb52
loc_40eb43:
mov edx, 1
sub edx, esi
mov esi, edx
dec ebx
jmp near ptr loc_40ea41
loc_40eb52:
call near ptr _ZN10CStreaming13FlushChannelsEv
pop edi
mov byte ptr ds:[unk_965538], 0
pop ebx
loc_40eb60:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
