.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z16TransformVectorsP5RwV3diRK16CSimpleTransformPKS_:near
extern _Z16TransformVectorsP5RwV3diRK7CMatrixPKS_:near
extern _Z6InvertRK7CMatrixRS_:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN16CSimpleTransform6InvertERKS_:near
extern _ZN7CMatrixD2Ev:near
extern _eh_handler_5345d0:near
extern sub_533560:near
extern unk_b6f998:byte
extern unk_b6fb7c:byte
extern unk_b6fb80:byte
extern unk_b6fb84:byte
extern unk_b6fbac:byte
extern unk_b6fbb0:byte
extern unk_b6fbb4:byte
extern unk_b6fbec:byte
extern unk_b71808:byte
public _ZN7CEntity24GetIsBoundingBoxOnScreenEv
public loc_53468e
public loc_5346d4
public loc_5346e0
public loc_53479b
public loc_5347ac
public loc_5347c4
.text segment byte public use32 'CODE'
_ZN7CEntity24GetIsBoundingBoxOnScreenEv:
push -1
push offset _eh_handler_5345d0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 0A0h
push ebp
mov ebp, ecx
movsx eax, word ptr [ebp + 022h]
mov ecx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov eax, dword ptr [ecx + 014h]
mov edx, dword ptr [eax]
mov ecx, dword ptr [ecx + 014h]
mov dword ptr [esp + 020h], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
add ecx, 0Ch
mov dword ptr [esp + 024h], edx
mov edx, dword ptr [ecx]
mov dword ptr [esp + 028h], eax
mov eax, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [esp + 030h], eax
mov eax, dword ptr [ebp + 014h]
test eax, eax
push esi
push edi
mov dword ptr [esp + 034h], edx
mov dword ptr [esp + 03Ch], ecx
je short loc_53468e
mov dword ptr [esp + 0A4h], 0
mov dword ptr [esp + 0A8h], 0
lea edx, [esp + 064h]
push edx
push eax
mov dword ptr [esp + 0BCh], 0
call near ptr _Z6InvertRK7CMatrixRS_
push offset unk_b6fb7c
lea eax, [esp + 070h]
push eax
lea ecx, [esp + 050h]
push 2
push ecx
call near ptr _Z16TransformVectorsP5RwV3diRK7CMatrixPKS_
add esp, 018h
lea ecx, [esp + 064h]
mov dword ptr [esp + 0B4h], 0FFFFFFFFh
call near ptr _ZN7CMatrixD2Ev
jmp short loc_5346d4
loc_53468e:
lea edx, [ebp + 4]
push edx
lea ecx, [esp + 01Ch]
mov dword ptr [esp + 01Ch], 0
mov dword ptr [esp + 020h], 0
mov dword ptr [esp + 024h], 0
mov dword ptr [esp + 028h], 0
call near ptr _ZN16CSimpleTransform6InvertERKS_
push offset unk_b6fb7c
lea eax, [esp + 01Ch]
push eax
lea ecx, [esp + 048h]
push 2
push ecx
call near ptr _Z16TransformVectorsP5RwV3diRK16CSimpleTransformPKS_
add esp, 010h
loc_5346d4:
mov edi, offset unk_b6fbec
xor esi, esi
jmp short loc_5346e0
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5346e0:
mov eax, dword ptr [esp + esi*1 + 040h]
shr eax, 01Fh
lea edx, [eax + eax*2]
mov eax, dword ptr [esp + esi*1 + 044h]
fld dword ptr [esp + edx*4 + 028h]
shr eax, 01Fh
fstp dword ptr [esp + 0Ch]
lea eax, [eax + eax*2]
fld dword ptr [esp + eax*4 + 02Ch]
mov eax, dword ptr [esp + esi*1 + 048h]
shr eax, 01Fh
fstp dword ptr [esp + 010h]
lea ecx, [eax + eax*2]
fld dword ptr [esp + ecx*4 + 030h]
lea edx, [esp + 0Ch]
push edx
fstp dword ptr [esp + 018h]
lea eax, [esp + 05Ch]
push eax
mov ecx, ebp
call near ptr sub_533560
mov ecx, dword ptr [eax]
mov dword ptr [esp + 0Ch], ecx
mov edx, dword ptr [eax + 4]
mov dword ptr [esp + 010h], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 014h], eax
fld dword ptr [esp + 014h]
fmul dword ptr [esi + unk_b6fb84]
fld dword ptr [esp + 010h]
fmul dword ptr [esi + unk_b6fb80]
faddp st(1), st(0)
fld dword ptr [esp + 0Ch]
fmul dword ptr [esi + unk_b6fb7c]
faddp st(1), st(0)
fcomp dword ptr [edi - 010h]
fnstsw ax
test ah, 041h
jne short loc_53479b
mov al, byte ptr ds:[unk_b6f998]
test al, al
je short loc_5347c4
fld dword ptr [esp + 014h]
fmul dword ptr [esi + unk_b6fbb4]
fld dword ptr [esp + 010h]
fmul dword ptr [esi + unk_b6fbb0]
faddp st(1), st(0)
fld dword ptr [esp + 0Ch]
fmul dword ptr [esi + unk_b6fbac]
faddp st(1), st(0)
fcomp dword ptr [edi]
fnstsw ax
test ah, 041h
je short loc_5347c4
loc_53479b:
add esi, 0Ch
add edi, 4
cmp esi, 018h
jl near ptr loc_5346e0
mov al, 1
loc_5347ac:
mov ecx, dword ptr [esp + 0ACh]
pop edi
pop esi
pop ebp
mov dword ptr fs:[0], ecx
add esp, 0ACh
ret
loc_5347c4:
inc dword ptr ds:[unk_b71808]
xor al, al
jmp short loc_5347ac
db 090h,090h
.text ends
end
