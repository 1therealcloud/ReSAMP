.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CDirectory8FindItemEPKcRjS2_:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN10CStreaming11RemoveModelEi:near
extern _ZN10CStreaming12RequestModelEii:near
extern _ZN10CStreaming16ms_aInfoForModelE:byte
extern _ZN10CStreaming19ms_pExtraObjectsDirE:byte
extern _ZN11CTheScripts13RemoveThisPedEP4CPed:near
extern _ZN14CBaseModelInfo16SetTexDictionaryEPKc:near
extern _ZN14CBaseModelInfo18ClearTexDictionaryEv:near
extern _ZN6CPools11ms_pPedPoolE:byte
extern _ZN6CPools14ms_pObjectPoolE:byte
extern _ZN6CWorld31RemoveReferencesToDeletedObjectEP7CEntity:near
extern _ZN6CWorld6RemoveEP7CEntity:near
extern _ZN7CKeyGen15GetUppercaseKeyEPKc:near
extern _ZN7CObject12CanBeDeletedEv:near
extern _ZN9CTxdStore11FindTxdSlotEPKc:near
extern _ZN9CTxdStore11ms_pTxdPoolE:byte
extern _ZN9CTxdStore6AddRefEi:near
extern _ZNK4CPed8IsPlayerEv:near
extern _txdReleaseWithoutUnload:near
extern aGeneric:byte
extern sub_5df150:near
extern unk_8e4904:byte
extern unk_8e4cc4:byte
extern unk_8e4cc7:byte
extern unk_8e4cc8:byte
extern unk_8e4ccc:byte
extern unk_a9b0cc:byte
extern unk_a9c06c:byte
public _ZN10CStreaming19RequestSpecialModelEiPKci
public loc_409d7e
public loc_409d9f
public loc_409da4
public loc_409dea
public loc_409dee
public loc_409df2
public loc_409e08
public loc_409e10
public loc_409e59
public loc_409e5d
public loc_409e61
public loc_409e65
public loc_409e80
public loc_409e8e
public loc_409e9b
public loc_409ea9
public loc_409eb7
public loc_409ec5
public loc_409ed3
public loc_409ee1
public loc_409eef
public loc_409efd
public loc_409f0b
public loc_409f38
public loc_409f40
public loc_409f5c
public loc_409f65
public loc_409f99
public loc_409f9a
.text segment byte public use32 'CODE'
_ZN10CStreaming19RequestSpecialModelEiPKci:
sub esp, 8
push ebx
mov ebx, dword ptr [esp + 010h]
push ebp
mov ebp, dword ptr [ebx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
push esi
mov esi, dword ptr [ebp + 4]
push edi
mov edi, dword ptr [esp + 020h]
push edi
call near ptr _ZN7CKeyGen15GetUppercaseKeyEPKc
add esp, 4
cmp eax, esi
jne short loc_409d7e
lea eax, [ebx + ebx*4]
mov edx, dword ptr [eax*4 + unk_8e4ccc]
test edx, edx
lea eax, [eax*4 + _ZN10CStreaming16ms_aInfoForModelE]
je short loc_409d7e
movzx ecx, byte ptr [eax + 7]
mov edi, dword ptr [eax + 8]
lea ecx, [ecx + ecx*2]
shl ecx, 4
mov ecx, dword ptr [ecx + unk_8e4904]
mov dword ptr [esp + 014h], edx
mov edx, dword ptr [esp + 024h]
push edx
add ecx, edi
push ebx
mov dword ptr [esp + 018h], ecx
call near ptr _ZN10CStreaming12RequestModelEii
add esp, 8
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
loc_409d7e:
cmp word ptr [ebp + 8], 0
jle near ptr loc_409e65
mov eax, dword ptr ds:[_ZN6CPools11ms_pPedPoolE]
mov edi, dword ptr [eax + 8]
test edi, edi
je short loc_409df2
mov ebx, edi
imul ebx, ebx, 07C4h
jmp short loc_409da4
loc_409d9f:
mov eax, dword ptr ds:[_ZN6CPools11ms_pPedPoolE]
loc_409da4:
dec edi
sub ebx, 07C4h
cmp word ptr [ebp + 8], 0
jle short loc_409dee
mov ecx, dword ptr [eax + 4]
cmp byte ptr [edi + ecx*1], 0
js short loc_409dea
mov esi, dword ptr [eax]
add esi, ebx
je short loc_409dea
movsx edx, word ptr [esi + 022h]
cmp edx, dword ptr [esp + 01Ch]
jne short loc_409dea
mov ecx, esi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
jne short loc_409dea
mov ecx, esi
call near ptr sub_5df150
test al, al
je short loc_409dea
push esi
call near ptr _ZN11CTheScripts13RemoveThisPedEP4CPed
add esp, 4
loc_409dea:
test edi, edi
jne short loc_409d9f
loc_409dee:
mov ebx, dword ptr [esp + 01Ch]
loc_409df2:
mov eax, dword ptr ds:[_ZN6CPools14ms_pObjectPoolE]
mov edi, dword ptr [eax + 8]
test edi, edi
je short loc_409e61
mov ebx, edi
imul ebx, ebx, 019Ch
jmp short loc_409e10
loc_409e08:
mov eax, dword ptr ds:[_ZN6CPools14ms_pObjectPoolE]
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_409e10:
dec edi
sub ebx, 019Ch
cmp word ptr [ebp + 8], 0
jle short loc_409e5d
mov ecx, dword ptr [eax + 4]
cmp byte ptr [edi + ecx*1], 0
js short loc_409e59
mov esi, dword ptr [eax]
add esi, ebx
je short loc_409e59
movsx edx, word ptr [esi + 022h]
cmp edx, dword ptr [esp + 01Ch]
jne short loc_409e59
mov ecx, esi
call near ptr _ZN7CObject12CanBeDeletedEv
test al, al
je short loc_409e59
push esi
call near ptr _ZN6CWorld6RemoveEP7CEntity
push esi
call near ptr _ZN6CWorld31RemoveReferencesToDeletedObjectEP7CEntity
mov eax, dword ptr [esi]
add esp, 8
push 1
mov ecx, esi
call dword ptr [eax]
loc_409e59:
test edi, edi
jne short loc_409e08
loc_409e5d:
mov ebx, dword ptr [esp + 01Ch]
loc_409e61:
mov edi, dword ptr [esp + 020h]
loc_409e65:
mov esi, dword ptr [ebp + 4]
push edi
call near ptr _ZN7CKeyGen15GetUppercaseKeyEPKc
add esp, 4
mov dword ptr [ebp + 4], eax
xor edx, edx
mov eax, offset unk_a9b0cc
jmp short loc_409e80
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_409e80:
mov ecx, dword ptr [eax - 4]
test ecx, ecx
je short loc_409e8e
cmp dword ptr [ecx + 4], esi
jne short loc_409e8e
mov edx, ecx
loc_409e8e:
mov ecx, dword ptr [eax]
test ecx, ecx
je short loc_409e9b
cmp dword ptr [ecx + 4], esi
jne short loc_409e9b
mov edx, ecx
loc_409e9b:
mov ecx, dword ptr [eax + 4]
test ecx, ecx
je short loc_409ea9
cmp dword ptr [ecx + 4], esi
jne short loc_409ea9
mov edx, ecx
loc_409ea9:
mov ecx, dword ptr [eax + 8]
test ecx, ecx
je short loc_409eb7
cmp dword ptr [ecx + 4], esi
jne short loc_409eb7
mov edx, ecx
loc_409eb7:
mov ecx, dword ptr [eax + 0Ch]
test ecx, ecx
je short loc_409ec5
cmp dword ptr [ecx + 4], esi
jne short loc_409ec5
mov edx, ecx
loc_409ec5:
mov ecx, dword ptr [eax + 010h]
test ecx, ecx
je short loc_409ed3
cmp dword ptr [ecx + 4], esi
jne short loc_409ed3
mov edx, ecx
loc_409ed3:
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_409ee1
cmp dword ptr [ecx + 4], esi
jne short loc_409ee1
mov edx, ecx
loc_409ee1:
mov ecx, dword ptr [eax + 018h]
test ecx, ecx
je short loc_409eef
cmp dword ptr [ecx + 4], esi
jne short loc_409eef
mov edx, ecx
loc_409eef:
mov ecx, dword ptr [eax + 01Ch]
test ecx, ecx
je short loc_409efd
cmp dword ptr [ecx + 4], esi
jne short loc_409efd
mov edx, ecx
loc_409efd:
mov ecx, dword ptr [eax + 020h]
test ecx, ecx
je short loc_409f0b
cmp dword ptr [ecx + 4], esi
jne short loc_409f0b
mov edx, ecx
loc_409f0b:
add eax, 028h
cmp eax, offset unk_a9c06c
jl near ptr loc_409e80
test edx, edx
je short loc_409f5c
movsx esi, word ptr [edx + 0Ah]
cmp esi, -1
je short loc_409f5c
mov eax, dword ptr ds:[_ZN9CTxdStore11ms_pTxdPoolE]
mov ecx, dword ptr [eax + 4]
cmp byte ptr [esi + ecx*1], 0
jns short loc_409f38
xor eax, eax
jmp short loc_409f40
loc_409f38:
mov eax, dword ptr [eax]
lea edx, [esi + esi*2]
lea eax, [eax + edx*4]
loc_409f40:
cmp dword ptr [eax], 0
je short loc_409f5c
push esi
call near ptr _ZN9CTxdStore6AddRefEi
push ebx
call near ptr _ZN10CStreaming11RemoveModelEi
push esi
call near ptr _txdReleaseWithoutUnload
add esp, 0Ch
jmp short loc_409f65
loc_409f5c:
push ebx
call near ptr _ZN10CStreaming11RemoveModelEi
add esp, 4
loc_409f65:
lea ecx, [esp + 014h]
push ecx
mov ecx, dword ptr ds:[_ZN10CStreaming19ms_pExtraObjectsDirE]
lea edx, [esp + 014h]
push edx
push edi
call near ptr _ZN10CDirectory8FindItemEPKcRjS2_
mov ecx, ebp
call near ptr _ZN14CBaseModelInfo18ClearTexDictionaryEv
push edi
call near ptr _ZN9CTxdStore11FindTxdSlotEPKc
add esp, 4
cmp eax, -1
mov ecx, ebp
jne short loc_409f99
push offset aGeneric
jmp short loc_409f9a
loc_409f99:
push edi
loc_409f9a:
call near ptr _ZN14CBaseModelInfo16SetTexDictionaryEPKc
mov ecx, dword ptr [esp + 010h]
mov edx, ecx
lea eax, [ebx + ebx*4]
shl eax, 2
and edx, 0FFFFFFh
mov dword ptr [eax + unk_8e4cc8], edx
mov edx, dword ptr [esp + 014h]
mov dword ptr [eax + unk_8e4ccc], edx
shr ecx, 018h
mov byte ptr [eax + unk_8e4cc7], cl
mov word ptr [eax + unk_8e4cc4], 0FFFFh
mov eax, dword ptr [esp + 024h]
push eax
push ebx
call near ptr _ZN10CStreaming12RequestModelEii
add esp, 8
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
