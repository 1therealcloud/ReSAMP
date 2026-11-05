.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN10CStreaming21GetDefaultCopCarModelEj:near
extern _ZN11CPopulation16m_LoadedGangCarsE:byte
extern _ZN11CPopulation23m_AppropriateLoadedCarsE:byte
extern _ZN11CPopulation25m_InAppropriateLoadedCarsE:byte
extern _ZN15CLoadedCarGroup13PickRandomCarEbb:near
extern __ftol2:near
extern _rand:near
extern unk_85862c:byte
extern unk_858b14:byte
public sub_6144b0
public loc_6144e0
public loc_614510
public loc_614534
public loc_614540
public loc_614564
public loc_614576
.text segment byte public use32 'CODE'
sub_6144b0:
push ecx
push esi
push edi
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 8], eax
fild dword ptr [esp + 8]
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_85862c]
call near ptr __ftol2
mov edi, eax
xor esi, esi
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_6144e0:
lea eax, [esi + edi*1]
cdq
mov ecx, 0Ah
idiv ecx
push 0
push 0
mov ecx, edx
imul ecx, ecx, 02Eh
add ecx, offset _ZN11CPopulation16m_LoadedGangCarsE
call near ptr _ZN15CLoadedCarGroup13PickRandomCarEbb
test eax, eax
jge short loc_614576
inc esi
cmp esi, 0Ah
jl short loc_6144e0
xor edx, edx
jmp short loc_614510
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_614510:
test edx, edx
movsx eax, word ptr [edx + _ZN11CPopulation23m_AppropriateLoadedCarsE]
jl short loc_614534
mov ecx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov cl, byte ptr [ecx + 04Dh]
cmp cl, 5
je short loc_614534
cmp cl, 7
je short loc_614534
cmp cl, 8
jne short loc_614576
loc_614534:
add edx, 2
cmp edx, 02Eh
jl short loc_614510
xor edx, edx
mov edi, edi
loc_614540:
test edx, edx
movsx eax, word ptr [edx + _ZN11CPopulation25m_InAppropriateLoadedCarsE]
jl short loc_614564
mov ecx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov cl, byte ptr [ecx + 04Dh]
cmp cl, 5
je short loc_614564
cmp cl, 7
je short loc_614564
cmp cl, 8
jne short loc_614576
loc_614564:
add edx, 2
cmp edx, 02Eh
jl short loc_614540
push 1
call near ptr _ZN10CStreaming21GetDefaultCopCarModelEj
add esp, 4
loc_614576:
pop edi
pop esi
pop ecx
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
