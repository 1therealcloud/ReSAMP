.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CCarEnterExit__GetNearestCarDoor:near
extern CTask_86EAAC__constructor:near
extern CTask_86EADC__constructor:near
extern CTask_86FBB4__constructor:near
extern CVector__MagnitudeSqr:near
extern CVector__Sub:near
extern _Z13FindPlayerPedi:near
extern _Z6InvertRK7CMatrixRS_:near
extern _ZN10CPedGroups12GetPedsGroupEPK4CPed:near
extern _ZN11CPopulation9RemovePedEP4CPed:near
extern _ZN12CTaskManager7SetTaskEP5CTaskib:near
extern _ZN20CTaskComplexSequence7AddTaskEP5CTask:near
extern _ZN20CTaskComplexSequenceC2Ev:near
extern _ZN5CTasknwEj:near
extern _ZN6CPools11ms_pPedPoolE:byte
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern _ZN7CMatrixD2Ev:near
extern _ZNK16CPedIntelligence14FindTaskByTypeEi:near
extern _ZmlRK7CMatrixRK7CVector:near
extern _eh_handler_6f8170:near
extern _vectorOpPlus:near
extern dotProduct:near
extern dummy_406D70:near
extern fZero:byte
extern unk_86f8f8:byte
extern unk_86fc28:byte
extern unk_86fc2c:byte
extern unk_86fc30:byte
extern unk_872368:byte
public sub_6f8170
public loc_6f81d2
public loc_6f81db
public loc_6f823a
public loc_6f824a
public loc_6f8270
public loc_6f8297
public loc_6f829d
public loc_6f82aa
public loc_6f82f3
public loc_6f82f7
public loc_6f83bc
public loc_6f83c9
public loc_6f8418
public loc_6f843d
public loc_6f8451
public loc_6f8453
public loc_6f846e
public loc_6f8476
public loc_6f8509
public loc_6f850e
public loc_6f8555
public loc_6f85b5
public loc_6f85b7
public loc_6f85f2
public loc_6f8618
public loc_6f861a
public loc_6f8679
public loc_6f867c
.text segment byte public use32 'CODE'
sub_6f8170:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_6f8170
push eax
mov dword ptr fs:[0], esp
sub esp, 0A0h
push ebp
push -1
mov ebp, ecx
call near ptr _Z13FindPlayerPedi
mov ecx, dword ptr [eax + 058Ch]
add esp, 4
cmp ecx, ebp
je near ptr loc_6f867c
mov eax, dword ptr [eax + 047Ch]
push ebx
push esi
mov esi, dword ptr [eax + 010h]
test esi, esi
push edi
je short loc_6f81db
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 010h]
cmp eax, 02BDh
je short loc_6f81d2
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 010h]
cmp eax, 02BCh
jne short loc_6f81db
loc_6f81d2:
cmp dword ptr [esi + 0Ch], ebp
je near ptr loc_6f8679
loc_6f81db:
xor eax, eax
mov al, byte ptr [ebp + 05B8h]
shr eax, 6
and eax, 1
mov dword ptr [esp + 028h], eax
mov al, byte ptr [ebp + 05CBh]
mov cl, al
and cl, 0Fh
shr al, 4
db 03Ah,0C8h ; cmp cl, al
je near ptr loc_6f8679
mov eax, dword ptr [ebp + 05CCh]
test eax, eax
lea esi, [ebp + 05CCh]
mov dword ptr [esp + 03Ch], esi
je near ptr loc_6f829d
mov ecx, dword ptr [eax + 0478h]
shr ecx, 012h
and ecx, 1
mov edi, 0100h
jne short loc_6f823a
test dword ptr [eax + 046Ch], edi
je near ptr loc_6f8679
loc_6f823a:
test ecx, ecx
je short loc_6f824a
test dword ptr [eax + 046Ch], edi
jne near ptr loc_6f8679
loc_6f824a:
mov eax, dword ptr [eax + 047Ch]
push 02C3h
mov ecx, eax
call near ptr _ZNK16CPedIntelligence14FindTaskByTypeEi
test eax, eax
jne near ptr loc_6f8679
mov ecx, dword ptr [esi]
test ecx, ecx
je short loc_6f8270
push esi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_6f8270:
mov eax, dword ptr [esi]
test dword ptr [eax + 0478h], 040000h
jne short loc_6f8297
test dword ptr [eax + 046Ch], edi
je short loc_6f8297
cmp dword ptr [eax + 058Ch], ebp
jne short loc_6f8297
push eax
call near ptr _ZN11CPopulation9RemovePedEP4CPed
add esp, 4
loc_6f8297:
mov dword ptr [esi], 0
loc_6f829d:
mov eax, dword ptr [ebp + 014h]
test eax, eax
lea ecx, [eax + 030h]
jne short loc_6f82aa
lea ecx, [ebp + 4]
loc_6f82aa:
fld dword ptr [ecx + 8]
mov ebx, dword ptr ds:[_ZN6CPools11ms_pPedPoolE]
fmul dword ptr [eax + 8]
mov edi, dword ptr [ebx + 8]
test edi, edi
fld dword ptr [ecx + 4]
fmul dword ptr [eax + 4]
mov dword ptr [esp + 024h], 0
mov dword ptr [esp + 038h], 0497423F0h
mov dword ptr [esp + 034h], ebx
faddp st(1), st(0)
fld dword ptr [ecx]
fmul dword ptr [eax]
faddp st(1), st(0)
fchs
fstp dword ptr [esp + 020h]
je near ptr loc_6f8679
mov eax, edi
imul eax, eax, 07C4h
jmp short loc_6f82f7
loc_6f82f3:
mov eax, dword ptr [esp + 010h]
loc_6f82f7:
mov edx, dword ptr [ebx + 4]
mov cl, byte ptr [edi + edx*1 - 1]
dec edi
sub eax, 07C4h
test cl, cl
mov dword ptr [esp + 02Ch], edi
mov dword ptr [esp + 010h], eax
js near ptr loc_6f8476
mov esi, dword ptr [ebx]
add esi, eax
je near ptr loc_6f8476
cmp byte ptr [esi + 0484h], 1
jne near ptr loc_6f8476
push esi
call near ptr _ZN10CPedGroups12GetPedsGroupEPK4CPed
add esp, 4
test eax, eax
jne near ptr loc_6f8476
mov eax, dword ptr [esi + 0480h]
test eax, eax
jne near ptr loc_6f8476
cmp dword ptr [esi + 0598h], 6
je near ptr loc_6f8476
mov eax, dword ptr [esi + 046Ch]
test ah, 1
jne near ptr loc_6f8476
test dword ptr [esi + 0478h], 040000h
jne near ptr loc_6f8476
mov eax, dword ptr [esi + 0530h]
cmp eax, 036h
je near ptr loc_6f8476
cmp eax, 037h
je near ptr loc_6f8476
cmp eax, 038h
je near ptr loc_6f8476
mov ecx, dword ptr [esi + 047Ch]
push 02BCh
call near ptr _ZNK16CPedIntelligence14FindTaskByTypeEi
test eax, eax
jne near ptr loc_6f8476
mov ebx, dword ptr [ebp + 014h]
test ebx, ebx
lea ecx, [ebx + 030h]
jne short loc_6f83bc
lea ecx, [ebp + 4]
loc_6f83bc:
mov edi, dword ptr [esi + 014h]
test edi, edi
lea eax, [edi + 030h]
jne short loc_6f83c9
lea eax, [esi + 4]
loc_6f83c9:
push ecx
push eax
lea eax, [esp + 058h]
push eax
call near ptr CVector__Sub
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 020h], ecx
mov dword ptr [esp + 028h], eax
add esp, 0Ch
lea ecx, [esp + 014h]
mov dword ptr [esp + 018h], edx
mov dword ptr [esp + 01Ch], 0
call near ptr CVector__MagnitudeSqr
fst dword ptr [esp + 030h]
fcomp dword ptr ds:[unk_872368]
fnstsw ax
test ah, 041h
je short loc_6f846e
test edi, edi
lea eax, [edi + 030h]
jne short loc_6f8418
lea eax, [esi + 4]
loc_6f8418:
push ebx
push eax
call near ptr dotProduct
fadd dword ptr [esp + 028h]
mov eax, dword ptr [esp + 030h]
add esp, 8
test eax, eax
jne short loc_6f843d
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
je short loc_6f846e
jmp short loc_6f8453
loc_6f843d:
cmp eax, 1
jne short loc_6f8451
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jnp short loc_6f846e
jmp short loc_6f8453
loc_6f8451:
fstp st(0)
loc_6f8453:
fld dword ptr [esp + 030h]
fcomp dword ptr [esp + 038h]
fnstsw ax
test ah, 5
jp short loc_6f846e
mov ecx, dword ptr [esp + 030h]
mov dword ptr [esp + 038h], ecx
mov dword ptr [esp + 024h], esi
loc_6f846e:
mov ebx, dword ptr [esp + 034h]
mov edi, dword ptr [esp + 02Ch]
loc_6f8476:
test edi, edi
jne near ptr loc_6f82f3
mov eax, dword ptr [esp + 024h]
test eax, eax
je near ptr loc_6f8679
lea edx, [esp + 020h]
push edx
lea ecx, [esp + 054h]
push ecx
push ebp
push eax
mov dword ptr [esp + 030h], edi
call near ptr CCarEnterExit__GetNearestCarDoor
xor esi, esi
mov dword ptr [esp + 0B8h], esi
mov dword ptr [esp + 0BCh], esi
mov eax, dword ptr [ebp + 014h]
lea edx, [esp + 078h]
push edx
push eax
mov dword ptr [esp + 0D0h], esi
call near ptr _Z6InvertRK7CMatrixRS_
lea eax, [esp + 068h]
push eax
lea ecx, [esp + 084h]
push ecx
lea edx, [esp + 07Ch]
push edx
call near ptr _ZmlRK7CMatrixRK7CVector
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 040h], eax
mov eax, dword ptr [esp + 04Ch]
add esp, 024h
cmp eax, esi
mov eax, dword ptr [ebp + 014h]
mov dword ptr [esp + 014h], ecx
mov dword ptr [esp + 018h], edx
lea ecx, [esp + 014h]
push eax
jne short loc_6f8509
call near ptr dummy_406D70
jmp short loc_6f850e
loc_6f8509:
call near ptr _vectorOpPlus
loc_6f850e:
push 058h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 010h], eax
cmp eax, esi
mov byte ptr [esp + 0B8h], 1
je short loc_6f8555
mov ecx, dword ptr ds:[unk_86fc30]
mov edx, dword ptr ds:[unk_86fc28]
push 1
push 1
push ecx
mov ecx, dword ptr ds:[unk_86fc2c]
push edx
push ecx
push 03E8h
push 0C350h
push ebp
mov ecx, eax
call near ptr CTask_86FBB4__constructor
mov esi, eax
loc_6f8555:
mov eax, dword ptr [esp + 014h]
mov ecx, dword ptr [esp + 018h]
mov edx, dword ptr [esp + 01Ch]
mov dword ptr [esp + 040h], offset unk_86f8f8
mov dword ptr [esp + 044h], eax
mov dword ptr [esp + 048h], ecx
mov dword ptr [esp + 04Ch], edx
lea edi, [esi + 044h]
mov dword ptr [edi], eax
mov dword ptr [edi + 4], ecx
mov bl, 2
mov dword ptr [edi + 8], edx
push 040h
mov byte ptr [esp + 0BCh], bl
mov dword ptr [esi + 050h], 7
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 010h], eax
test eax, eax
mov byte ptr [esp + 0B8h], 3
je short loc_6f85b5
mov ecx, eax
call near ptr _ZN20CTaskComplexSequenceC2Ev
mov edi, eax
jmp short loc_6f85b7
loc_6f85b5:
xor edi, edi
loc_6f85b7:
push esi
mov ecx, edi
mov byte ptr [esp + 0BCh], bl
call near ptr _ZN20CTaskComplexSequence7AddTaskEP5CTask
mov eax, dword ptr [esp + 028h]
test eax, eax
push 050h
jne short loc_6f85f2
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 010h], eax
test eax, eax
mov byte ptr [esp + 0B8h], 4
je short loc_6f8618
push ebp
mov ecx, eax
call near ptr CTask_86EAAC__constructor
jmp short loc_6f861a
loc_6f85f2:
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 010h], eax
test eax, eax
mov byte ptr [esp + 0B8h], 5
je short loc_6f8618
push 0
push 0
push ebp
mov ecx, eax
call near ptr CTask_86EADC__constructor
jmp short loc_6f861a
loc_6f8618:
xor eax, eax
loc_6f861a:
mov ecx, edi
push eax
mov byte ptr [esp + 0BCh], bl
call near ptr _ZN20CTaskComplexSequence7AddTaskEP5CTask
mov esi, dword ptr [esp + 024h]
mov eax, dword ptr [esi + 047Ch]
push 0
push 3
push edi
lea ecx, [eax + 4]
call near ptr _ZN12CTaskManager7SetTaskEP5CTaskib
mov al, byte ptr [ebp + 05CBh]
mov dl, al
inc dl
xor dl, al
and dl, 0Fh
xor dl, al
mov eax, dword ptr [esp + 03Ch]
push eax
mov ecx, esi
mov byte ptr [ebp + 05CBh], dl
mov dword ptr [eax], esi
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
lea ecx, [esp + 068h]
mov dword ptr [esp + 0B8h], 0FFFFFFFFh
call near ptr _ZN7CMatrixD2Ev
loc_6f8679:
pop edi
pop esi
pop ebx
loc_6f867c:
mov ecx, dword ptr [esp + 0A4h]
pop ebp
mov dword ptr fs:[0], ecx
add esp, 0ACh
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
