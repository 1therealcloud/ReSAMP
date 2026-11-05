.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN14CAETrackLoader13GetDataStreamEj:near
extern _ZN16CAEVorbisDecoderC2EP13CAEDataStreamb:near
extern _ZN19CAEStreamingChannel13PrepareStreamEP19CAEStreamingDecoderab:near
extern _ZN19CAEStreamingChannel14UpdatePlayTimeEv:near
extern _ZN19CAEStreamingChannel16GetActiveTrackIDEv:near
extern _ZN19CAEStreamingChannel17GetPlayingTrackIDEv:near
extern _Znwj:near
extern __imp__EnterCriticalSection@4:byte
extern __imp__LeaveCriticalSection@4:byte
extern _eh_handler_4f1290:near
extern sub_4f1de0:near
extern sub_4f1ff0:near
extern sub_4f35f0:near
extern userTracksStuff:byte
public _ZN15CAEStreamThread7ServiceEv
public loc_4f12c9
public loc_4f1318
public loc_4f136c
public loc_4f1398
public loc_4f13a0
public loc_4f13bd
public loc_4f13da
public loc_4f13e7
public loc_4f13f1
public loc_4f1406
public loc_4f143b
public loc_4f143d
public loc_4f1445
public loc_4f1476
public loc_4f1478
public loc_4f1497
public loc_4f149e
public loc_4f14c2
public loc_4f14c6
public loc_4f14fb
public loc_4f150c
public loc_4f1512
public loc_4f151f
.text segment byte public use32 'CODE'
_ZN15CAEStreamThread7ServiceEv:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_4f1290
push eax
mov dword ptr fs:[0], esp
sub esp, 01Ch
push ebp
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 8]
xor ebp, ebp
call near ptr _ZN19CAEStreamingChannel14UpdatePlayTimeEv
mov al, byte ptr [esi + 016h]
test al, al
je short loc_4f12c9
mov ecx, dword ptr [esi + 8]
mov byte ptr [esi + 016h], 0
mov eax, dword ptr [ecx]
call dword ptr [eax + 01Ch]
loc_4f12c9:
mov al, byte ptr [esi + 012h]
test al, al
jne short loc_4f1318
mov al, byte ptr [esi + 015h]
test al, al
jne near ptr loc_4f151f
mov ecx, dword ptr [esi + 8]
call near ptr _ZN19CAEStreamingChannel17GetPlayingTrackIDEv
mov ecx, dword ptr [esi + 8]
mov dword ptr [esi + 034h], eax
mov edx, dword ptr [ecx]
call dword ptr [edx + 0Ch]
mov ecx, dword ptr [esi + 8]
mov dword ptr [esi + 028h], eax
call near ptr _ZN19CAEStreamingChannel16GetActiveTrackIDEv
mov ecx, dword ptr [esi + 8]
mov dword ptr [esi + 030h], eax
mov eax, dword ptr [ecx]
call dword ptr [eax + 010h]
mov dword ptr [esi + 02Ch], eax
pop esi
pop ebp
mov ecx, dword ptr [esp + 01Ch]
mov dword ptr fs:[0], ecx
add esp, 028h
ret
loc_4f1318:
push ebx
lea eax, [esi + 038h]
push edi
push eax
mov dword ptr [esp + 028h], eax
call dword ptr ds:[__imp__EnterCriticalSection@4]
mov cl, byte ptr [esi + 013h]
mov ebx, dword ptr [esi + 020h]
cmp ebx, -1
mov edi, dword ptr [esi + 018h]
mov dl, byte ptr [esi + 024h]
mov al, byte ptr [esi + 014h]
mov byte ptr [esp + 013h], cl
mov ecx, dword ptr [esi + 01Ch]
mov dword ptr [esp + 014h], edi
mov dword ptr [esp + 020h], ebx
mov byte ptr [esp + 018h], dl
mov dword ptr [esp + 01Ch], ecx
mov byte ptr [esi + 012h], 0
je near ptr loc_4f13e7
test al, al
je short loc_4f136c
push ebx
mov ecx, offset userTracksStuff
call near ptr sub_4f35f0
jmp short loc_4f13a0
loc_4f136c:
push 028h
call near ptr _Znwj
mov edi, eax
add esp, 4
mov dword ptr [esp + 028h], edi
xor eax, eax
cmp edi, eax
mov dword ptr [esp + 034h], eax
je short loc_4f1398
mov ecx, dword ptr [esi + 0Ch]
push eax
push ebx
call near ptr _ZN14CAETrackLoader13GetDataStreamEj
push eax
mov ecx, edi
call near ptr _ZN16CAEVorbisDecoderC2EP13CAEDataStreamb
loc_4f1398:
mov dword ptr [esp + 034h], 0FFFFFFFFh
loc_4f13a0:
mov ebp, eax
test ebp, ebp
je short loc_4f13bd
mov edx, dword ptr [ebp]
mov ecx, ebp
call dword ptr [edx]
test al, al
jne short loc_4f13bd
mov eax, dword ptr [ebp]
push 1
mov ecx, ebp
call dword ptr [eax + 018h]
xor ebp, ebp
loc_4f13bd:
mov ecx, dword ptr [esi + 8]
call near ptr _ZN19CAEStreamingChannel17GetPlayingTrackIDEv
mov edi, dword ptr [esp + 014h]
cmp eax, edi
jne short loc_4f13f1
test ebp, ebp
je short loc_4f13da
mov ecx, dword ptr [esi + 8]
push ebp
call near ptr sub_4f1de0
loc_4f13da:
mov ecx, dword ptr [esi + 8]
call near ptr sub_4f1ff0
jmp near ptr loc_4f14c6
loc_4f13e7:
mov ecx, dword ptr [esi + 8]
push 0
call near ptr sub_4f1de0
loc_4f13f1:
mov al, byte ptr [esp + 013h]
test al, al
je short loc_4f1406
push edi
mov ecx, offset userTracksStuff
call near ptr sub_4f35f0
jmp short loc_4f1445
loc_4f1406:
push 028h
call near ptr _Znwj
mov edi, eax
add esp, 4
mov dword ptr [esp + 028h], edi
test edi, edi
mov dword ptr [esp + 034h], 1
je short loc_4f143b
mov ecx, dword ptr [esp + 014h]
push 0
push ecx
mov ecx, dword ptr [esi + 0Ch]
call near ptr _ZN14CAETrackLoader13GetDataStreamEj
push eax
mov ecx, edi
call near ptr _ZN16CAEVorbisDecoderC2EP13CAEDataStreamb
jmp short loc_4f143d
loc_4f143b:
xor eax, eax
loc_4f143d:
mov dword ptr [esp + 034h], 0FFFFFFFFh
loc_4f1445:
mov edi, eax
test edi, edi
je short loc_4f149e
mov edx, dword ptr [edi]
mov ecx, edi
call dword ptr [edx]
test al, al
mov ecx, edi
je short loc_4f1497
mov ebx, dword ptr [edi]
call dword ptr [ebx + 8]
mov ecx, eax
mov eax, dword ptr [esp + 01Ch]
xor edx, edx
div ecx
mov ecx, edi
push edx
call dword ptr [ebx + 010h]
test ebp, ebp
mov ecx, dword ptr [esi + 8]
je short loc_4f1476
push ebp
jmp short loc_4f1478
loc_4f1476:
push 0
loc_4f1478:
call near ptr sub_4f1de0
mov edx, dword ptr [esp + 018h]
mov ecx, dword ptr [esi + 8]
push 1
push edx
push edi
call near ptr _ZN19CAEStreamingChannel13PrepareStreamEP19CAEStreamingDecoderab
mov ebx, dword ptr [esp + 020h]
mov byte ptr [esi + 015h], 0
jmp short loc_4f14c6
loc_4f1497:
mov eax, dword ptr [edi]
push 1
call dword ptr [eax + 018h]
loc_4f149e:
mov ecx, dword ptr [esi + 8]
push 0
call near ptr sub_4f1de0
test ebp, ebp
je short loc_4f14c2
mov ecx, dword ptr [esp + 018h]
push 1
push ecx
mov ecx, dword ptr [esi + 8]
push ebp
call near ptr _ZN19CAEStreamingChannel13PrepareStreamEP19CAEStreamingDecoderab
mov byte ptr [esi + 015h], 0
jmp short loc_4f14c6
loc_4f14c2:
mov byte ptr [esi + 015h], 1
loc_4f14c6:
mov al, byte ptr [esi + 015h]
test al, al
jne short loc_4f14fb
mov ecx, dword ptr [esi + 8]
call near ptr _ZN19CAEStreamingChannel17GetPlayingTrackIDEv
mov ecx, dword ptr [esi + 8]
mov dword ptr [esi + 034h], eax
mov edx, dword ptr [ecx]
call dword ptr [edx + 0Ch]
mov ecx, dword ptr [esi + 8]
mov dword ptr [esi + 028h], eax
call near ptr _ZN19CAEStreamingChannel16GetActiveTrackIDEv
mov ecx, dword ptr [esi + 8]
mov dword ptr [esi + 030h], eax
mov eax, dword ptr [ecx]
call dword ptr [eax + 010h]
mov dword ptr [esi + 02Ch], eax
jmp short loc_4f1512
loc_4f14fb:
cmp ebx, -1
jne short loc_4f150c
mov eax, dword ptr [esp + 014h]
mov dword ptr [esi + 034h], eax
mov dword ptr [esi + 030h], eax
jmp short loc_4f1512
loc_4f150c:
mov dword ptr [esi + 034h], ebx
mov dword ptr [esi + 030h], ebx
loc_4f1512:
mov ecx, dword ptr [esp + 024h]
push ecx
call dword ptr ds:[__imp__LeaveCriticalSection@4]
pop edi
pop ebx
loc_4f151f:
mov ecx, dword ptr [esp + 024h]
pop esi
pop ebp
mov dword ptr fs:[0], ecx
add esp, 028h
ret
.text ends
end
