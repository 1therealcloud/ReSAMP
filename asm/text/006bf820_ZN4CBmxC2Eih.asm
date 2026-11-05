.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z17RwMatrixTransformP11RwMatrixTagPKS_15RwOpCombineType:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN5CBikeC2Eih:near
extern _ZTV4CBmx:byte
extern _eh_handler_6bf820:near
extern unk_b5d4bc:byte
public _ZN4CBmxC2Eih
public loc_6bf88c
public loc_6bf896
public loc_6bf8f0
public loc_6bf915
public loc_6bf950
public loc_6bf972
.text segment byte public use32 'CODE'
_ZN4CBmxC2Eih:
push -1
push offset _eh_handler_6bf820
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 050h
mov eax, dword ptr [esp + 064h]
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 06Ch]
push eax
mov ebp, ecx
push esi
mov dword ptr [esp + 014h], ebp
call near ptr _ZN5CBikeC2Eih
mov dword ptr [ebp], offset _ZTV4CBmx
mov ecx, dword ptr [esi*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov dword ptr [ebp + 0594h], 0Ah
mov edx, dword ptr [ecx]
xor ebx, ebx
mov dword ptr [esp + 064h], ebx
call dword ptr [edx + 038h]
shl eax, 5
mov eax, dword ptr [eax + unk_b5d4bc]
cmp eax, 7
mov dword ptr [ebp + 0640h], eax
jl short loc_6bf88c
cmp eax, 9
jle short loc_6bf896
loc_6bf88c:
mov dword ptr [ebp + 0640h], 7
loc_6bf896:
mov eax, dword ptr [ebp + 05B0h]
push edi
mov dword ptr [ebp + 0814h], ebx
mov dword ptr [ebp + 0818h], ebx
mov dword ptr [ebp + 081Ch], ebx
mov dword ptr [ebp + 0820h], ebx
mov dword ptr [ebp + 0824h], ebx
mov dword ptr [ebp + 0828h], ebx
mov byte ptr [ebp + 07B4h], bl
mov byte ptr [ebp + 07B5h], bl
mov byte ptr [ebp + 0834h], bl
lea esi, [eax + 010h]
mov ecx, 010h
lea edi, [esp + 020h]
rep movsd
mov esi, dword ptr [eax + 4]
cmp esi, ebx
mov dword ptr [esp + 074h], eax
je short loc_6bf915
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_6bf8f0:
push 2
lea eax, [esi + 010h]
push eax
lea ecx, [esp + 028h]
push ecx
call near ptr _Z17RwMatrixTransformP11RwMatrixTagPKS_15RwOpCombineType
mov esi, dword ptr [esi + 4]
mov eax, dword ptr [esp + 080h]
add esp, 0Ch
cmp esi, eax
je short loc_6bf915
cmp esi, ebx
jne short loc_6bf8f0
loc_6bf915:
mov eax, dword ptr [esp + 054h]
mov ecx, dword ptr [esp + 058h]
mov edx, dword ptr [esp + 050h]
mov dword ptr [esp + 018h], eax
mov eax, dword ptr [ebp + 05B4h]
mov dword ptr [esp + 01Ch], ecx
lea esi, [eax + 010h]
mov ecx, 010h
lea edi, [esp + 020h]
rep movsd
mov esi, dword ptr [eax + 4]
cmp esi, ebx
mov dword ptr [esp + 014h], edx
mov dword ptr [esp + 074h], eax
pop edi
je short loc_6bf972
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_6bf950:
push 2
lea edx, [esi + 010h]
push edx
lea eax, [esp + 024h]
push eax
call near ptr _Z17RwMatrixTransformP11RwMatrixTagPKS_15RwOpCombineType
mov esi, dword ptr [esi + 4]
mov eax, dword ptr [esp + 07Ch]
add esp, 0Ch
cmp esi, eax
je short loc_6bf972
cmp esi, ebx
jne short loc_6bf950
loc_6bf972:
fld dword ptr [esp + 014h]
mov ecx, dword ptr [esp + 05Ch]
fsub dword ptr [esp + 050h]
pop esi
mov eax, ebp
fst dword ptr [ebp + 082Ch]
fld dword ptr [esp + 010h]
fdiv st(0), st(1)
fstp dword ptr [ebp + 0830h]
pop ebp
pop ebx
fstp st(0)
mov dword ptr fs:[0], ecx
add esp, 05Ch
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
