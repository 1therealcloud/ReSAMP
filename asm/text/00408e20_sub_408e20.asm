.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN10CStreaming12RequestModelEii:near
extern _ZN10CStreaming16ms_aInfoForModelE:byte
extern _ZN10CStreaming20ms_pEndRequestedListE:byte
extern _ZN10CStreaming22ms_pStartRequestedListE:byte
extern _ZN12CCutsceneMgr21ms_cutsceneProcessingE:byte
extern _ZN14CStreamingInfo13ms_pArrayBaseE:byte
extern _ZN9CTxdStore11ms_pTxdPoolE:byte
extern unk_8e4904:byte
extern unk_8e4ba0:byte
extern unk_8e4cc6:byte
extern unk_8e4cc7:byte
extern unk_8e4cd0:byte
extern unk_8e4d5c:byte
extern unk_946750:byte
public sub_408e20
public loc_408e47
public loc_408e55
public loc_408e63
public loc_408e8b
public loc_408e99
public loc_408eb4
public loc_408f01
public loc_408f43
public loc_408f62
public loc_408f6e
public loc_408fa0
public loc_408fc2
public loc_408fed
public loc_409001
public loc_409003
public loc_40901e
public loc_409048
public loc_40904a
.text segment byte public use32 'CODE'
sub_408e20:
sub esp, 0Ch
mov eax, dword ptr ds:[_ZN10CStreaming22ms_pStartRequestedListE]
mov ax, word ptr [eax]
or ecx, 0FFFFFFFFh
cmp ax, cx
push ebx
push esi
mov dword ptr [esp + 8], ecx
mov ebx, ecx
mov dword ptr [esp + 010h], ecx
mov dword ptr [esp + 0Ch], ecx
jne short loc_408e47
xor esi, esi
jmp short loc_408e55
loc_408e47:
movsx eax, ax
lea edx, [eax + eax*4]
mov eax, dword ptr ds:[_ZN14CStreamingInfo13ms_pArrayBaseE]
lea esi, [eax + edx*4]
loc_408e55:
cmp esi, dword ptr ds:[_ZN10CStreaming20ms_pEndRequestedListE]
je near ptr loc_40901e
push ebp
push edi
loc_408e63:
mov ecx, esi
sub ecx, offset _ZN10CStreaming16ms_aInfoForModelE
mov eax, 066666667h
imul ecx
mov ax, word ptr [esi]
sar edx, 3
mov ecx, edx
shr ecx, 01Fh
add edx, ecx
db 066h,03Dh,0FFh,0FFh ; cmp ax, 0xffff
mov edi, edx
jne short loc_408e8b
xor ebp, ebp
jmp short loc_408e99
loc_408e8b:
movsx eax, ax
lea edx, [eax + eax*4]
mov eax, dword ptr ds:[_ZN14CStreamingInfo13ms_pArrayBaseE]
lea ebp, [eax + edx*4]
loc_408e99:
mov al, byte ptr [esp + 024h]
test al, al
je short loc_408eb4
mov eax, dword ptr ds:[unk_8e4ba0]
test eax, eax
je short loc_408eb4
test byte ptr [esi + 6], 010h
je near ptr loc_409001
loc_408eb4:
cmp edi, 04E20h
jge near ptr loc_408f43
mov ecx, dword ptr [edi*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
movsx eax, word ptr [ecx + 0Ah]
lea edx, [eax + eax*4]
movzx edx, byte ptr [edx*4 + unk_946750]
cmp edx, 1
je short loc_408f01
cmp edx, 3
je short loc_408f01
lea ecx, [edi + edi*4]
movzx edx, byte ptr [ecx*4 + unk_8e4cc6]
push edx
add eax, 04E20h
push eax
mov esi, ebp
call near ptr _ZN10CStreaming12RequestModelEii
add esp, 8
jmp near ptr loc_409003
loc_408f01:
mov eax, dword ptr [ecx]
call dword ptr [eax + 038h]
cmp eax, -1
je near ptr loc_408fc2
add eax, 063E7h
lea ecx, [eax + eax*4]
movzx ecx, byte ptr [ecx*4 + unk_8e4cd0]
cmp ecx, 1
je near ptr loc_408fc2
cmp ecx, 3
je near ptr loc_408fc2
push 8
push eax
mov esi, ebp
call near ptr _ZN10CStreaming12RequestModelEii
add esp, 8
jmp near ptr loc_409003
loc_408f43:
cmp edi, 061A8h
jge short loc_408fa0
mov eax, dword ptr ds:[_ZN9CTxdStore11ms_pTxdPoolE]
mov edx, dword ptr [eax + 4]
mov cl, byte ptr [edi + edx*1 - 04E20h]
test cl, cl
jns short loc_408f62
xor eax, eax
jmp short loc_408f6e
loc_408f62:
mov edx, dword ptr [eax]
lea ecx, [edi + edi*2 - 0EA60h]
lea eax, [edx + ecx*4]
loc_408f6e:
movsx eax, word ptr [eax + 6]
cmp eax, -1
je short loc_408fc2
add eax, 04E20h
lea ecx, [eax + eax*4]
movzx ecx, byte ptr [ecx*4 + unk_8e4cd0]
cmp ecx, 1
je short loc_408fc2
cmp ecx, 3
je short loc_408fc2
push 8
push eax
mov esi, ebp
call near ptr _ZN10CStreaming12RequestModelEii
add esp, 8
jmp short loc_409003
loc_408fa0:
cmp edi, 063E7h
jl short loc_408fc2
cmp edi, 0649Bh
jge short loc_408fc2
mov al, byte ptr ds:[_ZN12CCutsceneMgr21ms_cutsceneProcessingE]
test al, al
jne short loc_409001
cmp byte ptr ds:[unk_8e4d5c], 1
jne short loc_409001
loc_408fc2:
lea ecx, [edi + edi*4]
movzx eax, byte ptr [ecx*4 + unk_8e4cc7]
lea ecx, [ecx*4 + _ZN10CStreaming16ms_aInfoForModelE]
lea edx, [eax + eax*2]
shl edx, 4
mov eax, dword ptr [edx + unk_8e4904]
add eax, dword ptr [ecx + 8]
cmp eax, ebx
jae short loc_408fed
mov ebx, eax
mov dword ptr [esp + 018h], edi
loc_408fed:
cmp eax, dword ptr [esp + 010h]
jae short loc_409001
cmp eax, dword ptr [esp + 020h]
jb short loc_409001
mov dword ptr [esp + 010h], eax
mov dword ptr [esp + 014h], edi
loc_409001:
mov esi, ebp
loc_409003:
cmp ebp, dword ptr ds:[_ZN10CStreaming20ms_pEndRequestedListE]
jne near ptr loc_408e63
mov eax, dword ptr [esp + 014h]
cmp eax, -1
pop edi
pop ebp
jne short loc_40904a
mov ecx, dword ptr [esp + 010h]
loc_40901e:
cmp ecx, -1
jne short loc_409048
mov eax, dword ptr ds:[unk_8e4ba0]
test eax, eax
je short loc_409048
pop esi
mov dword ptr ds:[unk_8e4ba0], 0
pop ebx
add esp, 0Ch
mov dword ptr [esp + 8], 0
jmp near ptr sub_408e20
loc_409048:
mov eax, ecx
loc_40904a:
pop esi
pop ebx
add esp, 0Ch
ret
.text ends
end
