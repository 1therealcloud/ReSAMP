.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??_7CAEVorbisDecoder@@6B@:byte
extern _ZN19CAEStreamingDecoderD2Ev:near
extern _ZdlPv:near
extern _eh_handler_5023f0:near
extern ov_clear:near
public _CAudioFileVorbis__destructor
public loc_502434
.text segment byte public use32 'CODE'
_CAudioFileVorbis__destructor:
push -1
push offset _eh_handler_5023f0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
mov dword ptr [esi], offset ??_7CAEVorbisDecoder@@6B@
mov eax, dword ptr [esi + 018h]
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_502434
push eax
call near ptr ov_clear
mov eax, dword ptr [esi + 018h]
push eax
call near ptr _ZdlPv
add esp, 8
loc_502434:
mov ecx, esi
mov dword ptr [esp + 010h], 0FFFFFFFFh
call near ptr _ZN19CAEStreamingDecoderD2Ev
mov ecx, dword ptr [esp + 8]
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
