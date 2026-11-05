.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern GangPedsGrp:byte
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN10CStreaming11RemoveModelEi:near
extern _ZN10CStreaming12RequestModelEii:near
extern _ZN10CStreaming16ms_aInfoForModelE:byte
extern _ZN14CStreamingInfo13ms_pArrayBaseE:byte
extern _ZN14CStreamingInfo9AddToListEPS_:near
extern unk_8d2690:byte
extern unk_8e4ba8:byte
extern unk_8e4bac:byte
extern unk_8e4bb0:byte
extern unk_8e4c00:byte
extern unk_8e4c20:byte
extern unk_8e4c60:byte
extern unk_8e4cc6:byte
extern unk_8e4cd0:byte
extern unk_c0f358:byte
public _ZN10CStreaming24RemoveCurrentZonesModelsEv
public loc_40b08c
public loc_40b0d5
public loc_40b0e3
public loc_40b137
public loc_40b145
public loc_40b14b
public loc_40b17b
public loc_40b17d
public loc_40b227
public loc_40b235
public loc_40b2e3
public loc_40b2f1
.text segment byte public use32 'CODE'
_ZN10CStreaming24RemoveCurrentZonesModelsEv:
push ecx
push ebx
push ebp
push esi
push edi
mov edi, offset unk_8e4c00
lea ebx, [ebx]
loc_40b08c:
mov esi, dword ptr [edi]
test esi, esi
jl near ptr loc_40b14b
lea eax, [esi + esi*4]
shl eax, 2
mov dl, byte ptr [eax + unk_8e4cc6]
lea ecx, [eax + _ZN10CStreaming16ms_aInfoForModelE]
and dl, 0FDh
mov byte ptr [ecx + 6], dl
mov dl, byte ptr [eax + unk_8e4cc6]
test dl, 4
jne short loc_40b0e3
cmp byte ptr [eax + unk_8e4cd0], 1
jne short loc_40b0d5
cmp word ptr [ecx], -1
jne short loc_40b0e3
mov eax, dword ptr ds:[unk_8e4c60]
push eax
call near ptr _ZN14CStreamingInfo9AddToListEPS_
jmp short loc_40b0e3
loc_40b0d5:
test dl, 8
jne short loc_40b0e3
push esi
call near ptr _ZN10CStreaming11RemoveModelEi
add esp, 4
loc_40b0e3:
mov ecx, dword ptr [edi]
mov edx, dword ptr [ecx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
movsx edx, word ptr [edx + 0Ah]
add edx, 04E20h
lea eax, [edx + edx*4]
shl eax, 2
mov cl, byte ptr [eax + unk_8e4cc6]
lea esi, [eax + _ZN10CStreaming16ms_aInfoForModelE]
and cl, 0FDh
mov byte ptr [esi + 6], cl
mov cl, byte ptr [eax + unk_8e4cc6]
test cl, 4
jne short loc_40b145
cmp byte ptr [eax + unk_8e4cd0], 1
jne short loc_40b137
cmp word ptr [esi], -1
jne short loc_40b145
mov eax, dword ptr ds:[unk_8e4c60]
push eax
mov ecx, esi
call near ptr _ZN14CStreamingInfo9AddToListEPS_
jmp short loc_40b145
loc_40b137:
test cl, 8
jne short loc_40b145
push edx
call near ptr _ZN10CStreaming11RemoveModelEi
add esp, 4
loc_40b145:
mov dword ptr [edi], 0FFFFFFFFh
loc_40b14b:
add edi, 4
cmp edi, offset unk_8e4c20
jl near ptr loc_40b08c
push 2
push 7
mov dword ptr ds:[unk_8e4bb0], 0
call near ptr _ZN10CStreaming12RequestModelEii
mov edi, offset GangPedsGrp
add esp, 8
mov dword ptr [esp + 010h], edi
lea ecx, [ecx]
loc_40b17b:
xor ebx, ebx
loc_40b17d:
mov ecx, dword ptr [edi]
imul ecx, ecx, 015h
add ecx, ebx
mov ax, word ptr [ecx*2 + unk_c0f358]
cmp ax, 07D0h
je near ptr loc_40b2f1
movzx esi, ax
lea eax, [esi + esi*4]
shl eax, 2
mov dl, byte ptr [eax + unk_8e4cc6]
lea ecx, [eax + _ZN10CStreaming16ms_aInfoForModelE]
and dl, 0FDh
mov byte ptr [ecx + 6], dl
mov dl, byte ptr [eax + unk_8e4cc6]
test dl, 4
jne short loc_40b235
cmp byte ptr [eax + unk_8e4cd0], 1
jne short loc_40b227
cmp word ptr [ecx], -1
jne short loc_40b235
mov ebp, dword ptr ds:[_ZN14CStreamingInfo13ms_pArrayBaseE]
mov edi, dword ptr ds:[unk_8e4c60]
mov edx, ecx
sub edx, ebp
mov eax, 066666667h
imul edx
sar edx, 3
mov eax, edx
shr eax, 01Fh
add edx, eax
mov esi, edx
mov dx, word ptr [edi]
mov word ptr [ecx], dx
mov edx, edi
sub edx, ebp
mov eax, 066666667h
imul edx
sar edx, 3
mov eax, edx
shr eax, 01Fh
add edx, eax
mov word ptr [ecx + 2], dx
mov word ptr [edi], si
movsx eax, word ptr [ecx]
mov edx, dword ptr ds:[_ZN14CStreamingInfo13ms_pArrayBaseE]
mov edi, dword ptr [esp + 010h]
lea ecx, [eax + eax*4]
mov word ptr [edx + ecx*4 + 2], si
jmp short loc_40b235
loc_40b227:
test dl, 8
jne short loc_40b235
push esi
call near ptr _ZN10CStreaming11RemoveModelEi
add esp, 4
loc_40b235:
mov eax, dword ptr [edi]
imul eax, eax, 015h
add eax, ebx
movzx ecx, word ptr [eax*2 + unk_c0f358]
mov edx, dword ptr [ecx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
movsx esi, word ptr [edx + 0Ah]
add esi, 04E20h
lea eax, [esi + esi*4]
shl eax, 2
mov dl, byte ptr [eax + unk_8e4cc6]
lea ecx, [eax + _ZN10CStreaming16ms_aInfoForModelE]
and dl, 0FDh
mov byte ptr [ecx + 6], dl
mov dl, byte ptr [eax + unk_8e4cc6]
test dl, 4
jne short loc_40b2f1
cmp byte ptr [eax + unk_8e4cd0], 1
jne short loc_40b2e3
cmp word ptr [ecx], -1
jne short loc_40b2f1
mov ebp, dword ptr ds:[_ZN14CStreamingInfo13ms_pArrayBaseE]
mov edi, dword ptr ds:[unk_8e4c60]
mov edx, ecx
sub edx, ebp
mov eax, 066666667h
imul edx
sar edx, 3
mov eax, edx
shr eax, 01Fh
add edx, eax
mov esi, edx
mov dx, word ptr [edi]
mov word ptr [ecx], dx
mov edx, edi
sub edx, ebp
mov eax, 066666667h
imul edx
sar edx, 3
mov eax, edx
shr eax, 01Fh
add edx, eax
mov word ptr [ecx + 2], dx
mov word ptr [edi], si
movsx eax, word ptr [ecx]
mov edx, dword ptr ds:[_ZN14CStreamingInfo13ms_pArrayBaseE]
mov edi, dword ptr [esp + 010h]
lea ecx, [eax + eax*4]
mov word ptr [edx + ecx*4 + 2], si
jmp short loc_40b2f1
loc_40b2e3:
test dl, 8
jne short loc_40b2f1
push esi
call near ptr _ZN10CStreaming11RemoveModelEi
add esp, 4
loc_40b2f1:
inc ebx
cmp ebx, 5
jl near ptr loc_40b17d
add edi, 0Ch
cmp edi, offset unk_8d2690
mov dword ptr [esp + 010h], edi
jl near ptr loc_40b17b
pop edi
pop esi
xor eax, eax
pop ebp
mov dword ptr ds:[unk_8e4c20], 0FFFFFFFFh
mov word ptr ds:[unk_8e4bac], ax
mov word ptr ds:[unk_8e4ba8], ax
pop ebx
pop ecx
ret
db 0FFh,0EBh,099h,0EBh,081h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
db 090h,090h,090h,090h
.text ends
end
