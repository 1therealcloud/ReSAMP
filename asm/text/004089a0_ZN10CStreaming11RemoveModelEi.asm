.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CStreaming__ms_memoryUsed:byte
extern ThePaths:byte
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN10CStreaming14RemoveCarModelEi:near
extern _ZN10CStreaming16ms_aInfoForModelE:byte
extern _ZN10CStreaming21ms_numModelsRequestedE:byte
extern _ZN11CTheScripts15StreamedScriptsE:byte
extern _ZN14CStreamingInfo13ms_pArrayBaseE:byte
extern _ZN16CStreamedScripts30RemoveStreamedScriptFromMemoryEi:near
extern _ZN9CIplStore9RemoveIplEi:near
extern _ZN9CTxdStore9RemoveTxdEi:near
extern sub_410730:near
extern sub_44d0f0:near
extern sub_4d3f40:near
extern sub_72e700:near
extern unk_8e4af8:byte
extern unk_8e4b38:byte
extern unk_8e4ba0:byte
extern unk_8e4bb0:byte
extern unk_8e4c00:byte
extern unk_8e4c20:byte
extern unk_8e4cc2:byte
extern unk_8e4cc6:byte
extern unk_8e4ccc:byte
extern unk_8e4cd0:byte
public _ZN10CStreaming11RemoveModelEi
public loc_4089f3
public loc_4089fa
public loc_408a0a
public loc_408a28
public loc_408a44
public loc_408a5d
public loc_408a76
public loc_408a91
public loc_408aaa
public loc_408ac3
public loc_408ada
public loc_408b22
public loc_408b69
public loc_408b72
public loc_408b80
public loc_408b86
public loc_408b90
public loc_408bb5
public loc_408bd6
public loc_408bf7
public loc_408c18
public loc_408c41
public loc_408c5a
public loc_408c61
.text segment byte public use32 'CODE'
_ZN10CStreaming11RemoveModelEi:
push esi
mov esi, dword ptr [esp + 8]
push edi
lea edi, [esi + esi*4]
shl edi, 2
mov al, byte ptr [edi + unk_8e4cd0]
test al, al
je near ptr loc_408c61
push ebp
or ebp, 0FFFFFFFFh
cmp al, 1
jne near ptr loc_408ada
cmp esi, 04E20h
jge short loc_408a28
push ebx
mov ebx, dword ptr [esi*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov eax, dword ptr [ebx]
mov ecx, ebx
call dword ptr [eax + 020h]
mov edx, dword ptr [ebx]
mov ecx, ebx
call dword ptr [edx + 010h]
cmp al, 7
jne short loc_408a0a
mov ecx, dword ptr ds:[unk_8e4bb0]
mov eax, offset unk_8e4c00
loc_4089f3:
cmp dword ptr [eax], esi
jne short loc_4089fa
mov dword ptr [eax], ebp
dec ecx
loc_4089fa:
add eax, 4
cmp eax, offset unk_8e4c20
jl short loc_4089f3
mov dword ptr ds:[unk_8e4bb0], ecx
loc_408a0a:
mov eax, dword ptr [ebx]
mov ecx, ebx
call dword ptr [eax + 010h]
cmp al, 6
pop ebx
jne near ptr loc_408ac3
push esi
call near ptr _ZN10CStreaming14RemoveCarModelEi
add esp, 4
jmp near ptr loc_408ac3
loc_408a28:
cmp esi, 061A8h
jge short loc_408a44
lea ecx, [esi - 04E20h]
push ecx
call near ptr _ZN9CTxdStore9RemoveTxdEi
add esp, 4
jmp near ptr loc_408ac3
loc_408a44:
cmp esi, 062A7h
jge short loc_408a5d
lea edx, [esi - 061A8h]
push edx
call near ptr sub_410730
add esp, 4
jmp short loc_408ac3
loc_408a5d:
cmp esi, 063A7h
jge short loc_408a76
lea eax, [esi - 062A7h]
push eax
call near ptr _ZN9CIplStore9RemoveIplEi
add esp, 4
jmp short loc_408ac3
loc_408a76:
cmp esi, 063E7h
jge short loc_408a91
lea ecx, [esi - 063A7h]
push ecx
mov ecx, offset ThePaths
call near ptr sub_44d0f0
jmp short loc_408ac3
loc_408a91:
cmp esi, 0649Bh
jge short loc_408aaa
lea edx, [esi - 063E7h]
push edx
call near ptr sub_4d3f40
add esp, 4
jmp short loc_408ac3
loc_408aaa:
cmp esi, 06676h
jl short loc_408ac3
lea eax, [esi - 06676h]
push eax
mov ecx, offset _ZN11CTheScripts15StreamedScriptsE
call near ptr _ZN16CStreamedScripts30RemoveStreamedScriptFromMemoryEi
loc_408ac3:
mov ecx, dword ptr [edi + unk_8e4ccc]
mov eax, dword ptr ds:[CStreaming__ms_memoryUsed]
neg ecx
shl ecx, 0Bh
add eax, ecx
mov dword ptr ds:[CStreaming__ms_memoryUsed], eax
loc_408ada:
cmp word ptr [edi + _ZN10CStreaming16ms_aInfoForModelE], bp
mov al, byte ptr [edi + unk_8e4cd0]
je near ptr loc_408b69
cmp al, 2
jne short loc_408b22
mov ecx, dword ptr ds:[_ZN10CStreaming21ms_numModelsRequestedE]
mov al, byte ptr [edi + unk_8e4cc6]
dec ecx
test al, 010h
mov dword ptr ds:[_ZN10CStreaming21ms_numModelsRequestedE], ecx
je short loc_408b22
mov cl, byte ptr [edi + unk_8e4cc6]
mov eax, dword ptr ds:[unk_8e4ba0]
and cl, 0EFh
dec eax
mov byte ptr [edi + unk_8e4cc6], cl
mov dword ptr ds:[unk_8e4ba0], eax
loc_408b22:
movsx eax, word ptr [edi + _ZN10CStreaming16ms_aInfoForModelE]
mov ecx, dword ptr ds:[_ZN14CStreamingInfo13ms_pArrayBaseE]
lea edx, [eax + eax*4]
mov ax, word ptr [edi + unk_8e4cc2]
mov word ptr [ecx + edx*4 + 2], ax
movsx eax, word ptr [edi + unk_8e4cc2]
mov ecx, dword ptr ds:[_ZN14CStreamingInfo13ms_pArrayBaseE]
lea edx, [eax + eax*4]
mov ax, word ptr [edi + _ZN10CStreaming16ms_aInfoForModelE]
mov word ptr [ecx + edx*4], ax
mov word ptr [edi + _ZN10CStreaming16ms_aInfoForModelE], bp
mov word ptr [edi + unk_8e4cc2], bp
jmp short loc_408b90
loc_408b69:
cmp al, 3
jne short loc_408b90
mov eax, offset unk_8e4af8
loc_408b72:
cmp dword ptr [eax - 098h], esi
jne short loc_408b80
mov dword ptr [eax - 098h], ebp
loc_408b80:
cmp dword ptr [eax], esi
jne short loc_408b86
mov dword ptr [eax], ebp
loc_408b86:
add eax, 4
cmp eax, offset unk_8e4b38
jl short loc_408b72
loc_408b90:
cmp byte ptr [edi + unk_8e4cd0], 4
pop ebp
jne near ptr loc_408c5a
cmp esi, 04E20h
jge short loc_408bb5
call near ptr sub_72e700
mov byte ptr [edi + unk_8e4cd0], 0
pop edi
pop esi
ret
loc_408bb5:
cmp esi, 061A8h
jge short loc_408bd6
add esi, 0FFFFB1E0h
push esi
call near ptr _ZN9CTxdStore9RemoveTxdEi
add esp, 4
mov byte ptr [edi + unk_8e4cd0], 0
pop edi
pop esi
ret
loc_408bd6:
cmp esi, 062A7h
jge short loc_408bf7
add esi, 0FFFF9E58h
push esi
call near ptr sub_410730
add esp, 4
mov byte ptr [edi + unk_8e4cd0], 0
pop edi
pop esi
ret
loc_408bf7:
cmp esi, 063A7h
jge short loc_408c18
add esi, 0FFFF9D59h
push esi
call near ptr _ZN9CIplStore9RemoveIplEi
add esp, 4
mov byte ptr [edi + unk_8e4cd0], 0
pop edi
pop esi
ret
loc_408c18:
cmp esi, 063E7h
jl short loc_408c41
cmp esi, 0649Bh
jge short loc_408c41
add esi, 0FFFF9C19h
push esi
call near ptr sub_4d3f40
add esp, 4
mov byte ptr [edi + unk_8e4cd0], 0
pop edi
pop esi
ret
loc_408c41:
cmp esi, 06676h
jl short loc_408c5a
add esi, 0FFFF998Ah
push esi
mov ecx, offset _ZN11CTheScripts15StreamedScriptsE
call near ptr _ZN16CStreamedScripts30RemoveStreamedScriptFromMemoryEi
loc_408c5a:
mov byte ptr [edi + unk_8e4cd0], 0
loc_408c61:
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
