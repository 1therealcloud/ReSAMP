.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?RequestTxd@CStreaming@@QAEXII@Z:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN10CStreaming16ms_aInfoForModelE:byte
extern _ZN10CStreaming21ms_numModelsRequestedE:byte
extern _ZN10CStreaming22ms_pStartRequestedListE:byte
extern _ZN14CStreamingInfo13ms_pArrayBaseE:byte
extern _ZN14CStreamingInfo9AddToListEPS_:near
extern _getTXDEntryParentIndex:near
extern unk_8e4ba0:byte
extern unk_8e4c60:byte
extern unk_8e4cc6:byte
extern unk_8e4cd0:byte
public _ZN10CStreaming12RequestModelEii
public loc_408828
public loc_40882f
public loc_4088bc
public loc_4088db
public loc_408934
public loc_408957
public loc_40895a
public loc_40897f
public loc_408990
.text segment byte public use32 'CODE'
_ZN10CStreaming12RequestModelEii:
push ebx
mov ebx, dword ptr [esp + 0Ch]
push ebp
mov ebp, dword ptr [esp + 0Ch]
push esi
push edi
lea edi, [ebp + ebp*4]
shl edi, 2
mov al, byte ptr [edi + unk_8e4cd0]
cmp al, 2
jne short loc_408828
test bl, 010h
je short loc_40882f
test byte ptr [edi + unk_8e4cc6], 010h
jne short loc_40882f
mov ecx, dword ptr ds:[unk_8e4ba0]
mov al, byte ptr [edi + unk_8e4cc6]
inc ecx
or al, 010h
mov dword ptr ds:[unk_8e4ba0], ecx
mov byte ptr [edi + unk_8e4cc6], al
jmp short loc_40882f
loc_408828:
test al, al
je short loc_40882f
and ebx, 0FFFFFFEFh
loc_40882f:
mov dl, byte ptr [edi + unk_8e4cc6]
lea esi, [edi + _ZN10CStreaming16ms_aInfoForModelE]
or dl, bl
mov byte ptr [esi + 6], dl
mov al, byte ptr [edi + unk_8e4cd0]
cmp al, 1
jne near ptr loc_4088db
cmp word ptr [esi], -1
je near ptr loc_408990
cmp ebp, 04E20h
movsx eax, word ptr [esi]
mov cx, word ptr [esi + 2]
mov edx, dword ptr ds:[_ZN14CStreamingInfo13ms_pArrayBaseE]
lea eax, [eax + eax*4]
mov word ptr [edx + eax*4 + 2], cx
movsx eax, word ptr [esi + 2]
mov cx, word ptr [esi]
mov edx, dword ptr ds:[_ZN14CStreamingInfo13ms_pArrayBaseE]
lea eax, [eax + eax*4]
mov word ptr [edx + eax*4], cx
mov word ptr [esi], 0FFFFh
mov word ptr [esi + 2], 0FFFFh
jge short loc_4088bc
mov ecx, dword ptr [ebp*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov eax, dword ptr [ecx]
call dword ptr [eax + 010h]
cmp al, 7
je near ptr loc_408990
mov ecx, dword ptr [ebp*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov edx, dword ptr [ecx]
call dword ptr [edx + 010h]
cmp al, 6
je near ptr loc_408990
loc_4088bc:
test byte ptr [edi + unk_8e4cc6], 6
jne near ptr loc_408990
mov eax, dword ptr ds:[unk_8e4c60]
push eax
mov ecx, esi
call near ptr _ZN14CStreamingInfo9AddToListEPS_
pop edi
pop esi
pop ebp
pop ebx
ret
loc_4088db:
cmp al, 3
je near ptr loc_408990
cmp al, 2
je near ptr loc_408990
cmp al, 4
je near ptr loc_408990
test al, al
jne near ptr loc_40897f
cmp ebp, 04E20h
jge short loc_408934
mov ebp, dword ptr [ebp*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
movsx ecx, word ptr [ebp + 0Ah]
push ebx
push ecx
call near ptr ?RequestTxd@CStreaming@@QAEXII@Z
mov edx, dword ptr [ebp]
add esp, 8
mov ecx, ebp
call dword ptr [edx + 038h]
cmp eax, -1
je short loc_40895a
add eax, 063E7h
push 8
push eax
call near ptr _ZN10CStreaming12RequestModelEii
jmp short loc_408957
loc_408934:
cmp ebp, 061A8h
jge short loc_40895a
add ebp, 0FFFFB1E0h
push ebp
call near ptr _getTXDEntryParentIndex
add esp, 4
cmp eax, -1
je short loc_40895a
push ebx
push eax
call near ptr ?RequestTxd@CStreaming@@QAEXII@Z
loc_408957:
add esp, 8
loc_40895a:
mov eax, dword ptr ds:[_ZN10CStreaming22ms_pStartRequestedListE]
push eax
mov ecx, esi
call near ptr _ZN14CStreamingInfo9AddToListEPS_
mov ecx, dword ptr ds:[_ZN10CStreaming21ms_numModelsRequestedE]
inc ecx
test bl, 010h
mov dword ptr ds:[_ZN10CStreaming21ms_numModelsRequestedE], ecx
je short loc_40897f
inc dword ptr ds:[unk_8e4ba0]
loc_40897f:
mov byte ptr [edi + unk_8e4cc6], 0
or byte ptr [esi + 6], bl
mov byte ptr [edi + unk_8e4cd0], 2
loc_408990:
pop edi
pop esi
pop ebp
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
