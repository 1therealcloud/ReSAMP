.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CMemoryMgr4FreeEPv:near
extern _ZN12CAnimManager27RemoveFromUncompressedCacheEP19CAnimBlendHierarchy:near
extern _ZN18CAnimBlendSequenceD2Ev:near
extern _ZdlPv:near
extern __vector_destructor:near
public _ZN19CAnimBlendHierarchy19RemoveAnimSequencesEv
public loc_4cf90f
public loc_4cf91b
public loc_4cf91d
public loc_4cf94c
public loc_4cf96d
.text segment byte public use32 'CODE'
_ZN19CAnimBlendHierarchy19RemoveAnimSequencesEv:
push esi
push edi
mov edi, ecx
mov eax, dword ptr [edi + 4]
xor esi, esi
test eax, eax
je short loc_4cf91d
mov cx, word ptr [eax + 4]
mov dl, cl
shr dl, 3
test dl, 1
je short loc_4cf91b
shr cl, 2
test cl, 1
je short loc_4cf90f
mov cl, byte ptr [eax + 4]
mov eax, dword ptr [eax + 8]
shr cl, 1
mov esi, eax
jmp short loc_4cf91d
loc_4cf90f:
mov dl, byte ptr [eax + 4]
mov eax, dword ptr [eax + 8]
shr dl, 1
mov esi, eax
jmp short loc_4cf91d
loc_4cf91b:
xor esi, esi
loc_4cf91d:
push edi
call near ptr _ZN12CAnimManager27RemoveFromUncompressedCacheEP19CAnimBlendHierarchy
mov eax, dword ptr [edi + 4]
add esp, 4
test eax, eax
je short loc_4cf94c
mov ecx, dword ptr [eax - 4]
push ebx
lea ebx, [eax - 4]
push offset _ZN18CAnimBlendSequenceD2Ev
push ecx
push 0Ch
push eax
call near ptr __vector_destructor
push ebx
call near ptr _ZdlPv
add esp, 4
pop ebx
loc_4cf94c:
test esi, esi
mov dword ptr [edi + 4], 0
mov word ptr [edi + 8], 0
mov dword ptr [edi + 010h], 0
je short loc_4cf96d
push esi
call near ptr _ZN10CMemoryMgr4FreeEPv
add esp, 4
loc_4cf96d:
pop edi
pop esi
ret
.text ends
end
