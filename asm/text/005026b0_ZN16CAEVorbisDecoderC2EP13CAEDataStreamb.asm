.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??_7CAEVorbisDecoder@@6B@:byte
extern _ZN19CAEStreamingDecoderC2EP13CAEDataStream:near
extern _vorbisCloseCB:near
extern _vorbisReadCB:near
extern _vorbisSeekCB:near
extern _vorbisTellCB:near
public _ZN16CAEVorbisDecoderC2EP13CAEDataStreamb
.text segment byte public use32 'CODE'
_ZN16CAEVorbisDecoderC2EP13CAEDataStreamb:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
push edi
mov esi, ecx
call near ptr _ZN19CAEStreamingDecoderC2EP13CAEDataStream
mov cl, byte ptr [esp + 010h]
xor eax, eax
mov dword ptr [esi + 020h], edi
mov byte ptr [esi + 01Ch], al
mov dword ptr [esi + 024h], eax
mov dword ptr [esi + 018h], eax
pop edi
mov dword ptr [esi], offset ??_7CAEVorbisDecoder@@6B@
mov byte ptr [esi + 01Dh], cl
mov dword ptr [esi + 8], offset _vorbisReadCB
mov dword ptr [esi + 010h], offset _vorbisCloseCB
mov dword ptr [esi + 0Ch], offset _vorbisSeekCB
mov dword ptr [esi + 014h], offset _vorbisTellCB
mov eax, esi
pop esi
ret 8
db 090h,090h,090h,090h
.text ends
end
