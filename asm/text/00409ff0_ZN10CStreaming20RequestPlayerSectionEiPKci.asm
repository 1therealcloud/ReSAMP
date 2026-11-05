.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CDirectory8FindItemEPKcRjS2_:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN10CStreaming11RemoveModelEi:near
extern _ZN10CStreaming12RequestModelEii:near
extern _ZN10CStreaming19ms_pExtraObjectsDirE:byte
extern _ZN7CKeyGen15GetUppercaseKeyEPKc:near
extern unk_8e4cc7:byte
extern unk_8e4cc8:byte
extern unk_8e4ccc:byte
public _ZN10CStreaming20RequestPlayerSectionEiPKci
public loc_40a06b
.text segment byte public use32 'CODE'
_ZN10CStreaming20RequestPlayerSectionEiPKci:
push ecx
push ebx
mov ebx, dword ptr [esp + 010h]
push ebp
push esi
mov esi, dword ptr [esp + 014h]
push edi
mov edi, dword ptr [esi*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov ebp, dword ptr [edi + 4]
push ebx
call near ptr _ZN7CKeyGen15GetUppercaseKeyEPKc
add esp, 4
cmp eax, ebp
je short loc_40a06b
push esi
call near ptr _ZN10CStreaming11RemoveModelEi
push ebx
call near ptr _ZN7CKeyGen15GetUppercaseKeyEPKc
or byte ptr [edi + 013h], 2
add esp, 8
lea ecx, [esp + 010h]
push ecx
lea edx, [esp + 01Ch]
push edx
mov dword ptr [edi + 4], eax
mov ecx, dword ptr ds:[_ZN10CStreaming19ms_pExtraObjectsDirE]
push ebx
call near ptr _ZN10CDirectory8FindItemEPKcRjS2_
mov ecx, dword ptr [esp + 018h]
mov edx, ecx
lea eax, [esi + esi*4]
shl eax, 2
and edx, 0FFFFFFh
mov dword ptr [eax + unk_8e4cc8], edx
mov edx, dword ptr [esp + 010h]
shr ecx, 018h
mov dword ptr [eax + unk_8e4ccc], edx
mov byte ptr [eax + unk_8e4cc7], cl
loc_40a06b:
mov eax, dword ptr [esp + 020h]
push eax
push esi
call near ptr _ZN10CStreaming12RequestModelEii
add esp, 8
pop edi
pop esi
pop ebp
pop ebx
pop ecx
ret
db 090h
.text ends
end
