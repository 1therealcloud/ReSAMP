.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0CTaskComplexJump@@QAE@I@Z:near
extern CTaskSimpleClimb__ctor:near
extern CTaskSimpleHitHead__ctor:near
extern CTask_86F334__constructor:near
extern CTask_86F334__constructor2:near
extern CTask_86F364__constructor:near
extern CTask_86F390__constructor:near
extern CheckTaskGoToPOINT:near
extern _ZN16IKChainManager_c6LookAtEPcP4CPedP7CEntityiiP5RwV3dhfiih:near
extern _ZN16IKChainManager_c9IsLookingEP4CPed:near
extern _ZN5CTasknwEj:near
extern _ZNK12CTaskManager16GetTaskSecondaryEi:near
extern _ZNK16CPedIntelligence14FindTaskByTypeEi:near
extern _eh_handler_4bf2b0:near
extern aCompbldgcollre:byte
extern g_ikChainMan:byte
extern random:near
extern sub_4ad1e0:near
extern sub_4b3120:near
extern sub_5f1c40:near
extern sub_5f32d0:near
extern sub_5f7f10:near
extern sub_6803a0:near
extern sub_698680:near
extern unk_86c8f4:byte
extern unk_8d2edc:byte
extern unk_8d2f34:byte
public sub_4bf2b0
public loc_4bf3c3
public loc_4bf40e
public loc_4bf416
public loc_4bf423
public loc_4bf474
public loc_4bf48b
public loc_4bf48e
public loc_4bf4a4
public loc_4bf4bb
public loc_4bf525
public loc_4bf533
public loc_4bf537
public loc_4bf583
public loc_4bf5b2
public loc_4bf5c0
public loc_4bf5db
public loc_4bf5fd
public loc_4bf654
public loc_4bf65e
public loc_4bf68e
public loc_4bf693
public loc_4bf6a4
public loc_4bf70d
public loc_4bf710
public loc_4bf729
public loc_4bf76a
public loc_4bf7b4
public loc_4bf7c6
public loc_4bf821
public loc_4bf884
public loc_4bf8bd
public loc_4bf926
public loc_4bf943
public loc_4bf963
public loc_4bf995
public loc_4bf997
public loc_4bf99a
public loc_4bf99d
.text segment byte public use32 'CODE'
sub_4bf2b0:
push -1
push offset _eh_handler_4bf2b0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 048h
push edi
mov edi, dword ptr [esp + 060h]
test edi, edi
mov dword ptr [esp + 4], ecx
je near ptr loc_4bf99d
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 068h]
mov eax, dword ptr [esi + 014h]
test eax, eax
mov dword ptr [esp + 01Ch], eax
je near ptr loc_4bf99a
mov ecx, dword ptr [ecx]
lea eax, [esi + 024h]
push ecx
mov ecx, esi
lea ebx, [esi + 018h]
mov dword ptr [esp + 018h], eax
call near ptr sub_4ad1e0
mov byte ptr [esp + 018h], al
movsx eax, word ptr [esi + 0Eh]
cmp eax, 1
mov dword ptr [esp + 068h], eax
je near ptr loc_4bf99a
mov esi, dword ptr [esp + 010h]
mov edx, dword ptr [esi]
mov ecx, dword ptr [edx + 047Ch]
push 03E8h
call near ptr _ZNK16CPedIntelligence14FindTaskByTypeEi
mov ebp, eax
mov eax, dword ptr [esi]
mov ecx, dword ptr [eax + 047Ch]
push 038Bh
call near ptr _ZNK16CPedIntelligence14FindTaskByTypeEi
mov ecx, dword ptr [esi]
mov ecx, dword ptr [ecx + 047Ch]
push 02CEh
mov dword ptr [esp + 028h], eax
call near ptr _ZNK16CPedIntelligence14FindTaskByTypeEi
mov edx, dword ptr [edi]
mov ecx, edi
mov dword ptr [esp + 020h], eax
call dword ptr [edx + 010h]
push edi
call near ptr sub_698680
mov edi, dword ptr [esp + 020h]
push edi
call near ptr sub_4b3120
add esp, 8
test al, al
je short loc_4bf3c3
mov ebx, dword ptr [esp + 070h]
push ebx
call near ptr CheckTaskGoToPOINT
add esp, 4
test al, al
je near ptr loc_4bf99a
push 054h
add ebx, 0Ch
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 070h], eax
test eax, eax
mov dword ptr [esp + 060h], 0
je near ptr loc_4bf995
mov ecx, dword ptr [esp + 068h]
push edi
push ebx
push ecx
mov ecx, eax
call near ptr CTask_86F364__constructor
jmp near ptr loc_4bf997
loc_4bf3c3:
push 0400h
xor edi, edi
push edi
call near ptr random
mov esi, dword ptr [esp + 078h]
and eax, 0Fh
cmp al, 0Fh
push esi
sete byte ptr [esp + 078h]
call near ptr CheckTaskGoToPOINT
add esp, 0Ch
neg al
sbb eax, eax
and eax, esi
mov esi, dword ptr [esp + 010h]
mov ecx, dword ptr [esi]
mov edx, eax
test byte ptr [ecx + 046Ch], 1
je short loc_4bf416
fld dword ptr [ebx + 8]
fcomp dword ptr ds:[unk_86c8f4]
fnstsw ax
test ah, 041h
jne short loc_4bf416
loc_4bf40e:
mov dword ptr [esi + 024h], edi
jmp near ptr loc_4bf99a
loc_4bf416:
cmp edx, edi
jne short loc_4bf474
cmp ebp, edi
je short loc_4bf423
cmp dword ptr [ebp + 010h], edi
jne short loc_4bf474
loc_4bf423:
mov al, byte ptr [esp + 018h]
test al, al
je short loc_4bf40e
mov edx, dword ptr [esp + 014h]
mov eax, dword ptr [esp + 01Ch]
push edx
push ebx
push eax
push ecx
call near ptr sub_5f32d0
add esp, 010h
test al, al
jne short loc_4bf40e
cmp dword ptr [esp + 068h], 4
jle short loc_4bf40e
push 010h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 070h], eax
cmp eax, edi
mov dword ptr [esp + 060h], 0Dh
je near ptr loc_4bf995
mov ecx, eax
call near ptr CTaskSimpleHitHead__ctor
jmp near ptr loc_4bf997
loc_4bf474:
cmp ebp, edi
je short loc_4bf4a4
mov eax, dword ptr [ebp + 010h]
cmp eax, edi
je short loc_4bf4a4
mov edx, dword ptr [eax + 014h]
cmp edx, edi
je short loc_4bf48b
lea eax, [edx + 030h]
jmp short loc_4bf48e
loc_4bf48b:
add eax, 4
loc_4bf48e:
mov edx, dword ptr [eax]
mov dword ptr [esp + 028h], edx
mov edx, dword ptr [eax + 4]
mov dword ptr [esp + 02Ch], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 030h], eax
jmp short loc_4bf4bb
loc_4bf4a4:
add edx, 0Ch
mov eax, dword ptr [edx]
mov dword ptr [esp + 028h], eax
mov eax, dword ptr [edx + 4]
mov edx, dword ptr [edx + 8]
mov dword ptr [esp + 02Ch], eax
mov dword ptr [esp + 030h], edx
loc_4bf4bb:
mov al, byte ptr [esp + 018h]
test al, al
je near ptr loc_4bf821
mov edi, dword ptr [esp + 024h]
test edi, edi
jne short loc_4bf533
test ebp, ebp
jne short loc_4bf533
mov esi, dword ptr [esp + 020h]
test esi, esi
jne short loc_4bf537
mov al, byte ptr [esp + 06Ch]
test al, al
jne short loc_4bf537
push 04Ch
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 070h], eax
test eax, eax
mov dword ptr [esp + 060h], 7
je short loc_4bf525
mov ecx, dword ptr [esp + 018h]
mov edx, dword ptr [esp + 014h]
push ecx
push ebx
push edx
mov edx, dword ptr [esp + 074h]
lea ecx, [esp + 034h]
push ecx
push edx
mov ecx, eax
call near ptr CTask_86F334__constructor
mov ecx, dword ptr [esp + 010h]
mov dword ptr [ecx + 024h], eax
jmp near ptr loc_4bf99a
loc_4bf525:
mov ecx, dword ptr [esp + 010h]
xor eax, eax
mov dword ptr [ecx + 024h], eax
jmp near ptr loc_4bf99a
loc_4bf533:
mov esi, dword ptr [esp + 020h]
loc_4bf537:
mov edx, dword ptr [esp + 014h]
mov eax, dword ptr [esp + 01Ch]
push edx
push ebx
push eax
push ecx
call near ptr sub_5f32d0
add esp, 010h
test al, al
je short loc_4bf5c0
cmp dword ptr [esp + 068h], 4
jle short loc_4bf583
push 0Ch
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 070h], eax
test eax, eax
mov dword ptr [esp + 060h], 1
je short loc_4bf525
mov ecx, eax
call near ptr CTask_86F390__constructor
mov ecx, dword ptr [esp + 010h]
mov dword ptr [ecx + 024h], eax
jmp near ptr loc_4bf99a
loc_4bf583:
push 014h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 070h], eax
test eax, eax
mov dword ptr [esp + 060h], 2
je short loc_4bf5b2
push 0
mov ecx, eax
call near ptr ??0CTaskComplexJump@@QAE@I@Z
mov edx, dword ptr [esp + 010h]
mov dword ptr [edx + 024h], eax
jmp near ptr loc_4bf99a
loc_4bf5b2:
mov edx, dword ptr [esp + 010h]
xor eax, eax
mov dword ptr [edx + 024h], eax
jmp near ptr loc_4bf99a
loc_4bf5c0:
test ebp, ebp
je near ptr loc_4bf65e
mov esi, dword ptr [ebp + 010h]
test esi, esi
jne short loc_4bf5db
mov eax, dword ptr [esp + 010h]
mov dword ptr [eax + 024h], esi
jmp near ptr loc_4bf99a
loc_4bf5db:
mov edi, dword ptr [esp + 010h]
mov ecx, dword ptr [edi]
push 1
push esi
push ecx
call near ptr sub_5f1c40
add esp, 0Ch
test al, al
je short loc_4bf5fd
mov dword ptr [edi + 024h], 0
jmp near ptr loc_4bf99a
loc_4bf5fd:
push 04Ch
mov dword ptr [esp + 038h], 0
mov dword ptr [esp + 03Ch], 0
mov dword ptr [esp + 040h], 0
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 070h], eax
test eax, eax
mov dword ptr [esp + 060h], 3
je short loc_4bf654
mov edx, dword ptr [esp + 018h]
mov ecx, dword ptr [esp + 014h]
push edx
push ebx
push ecx
mov ecx, dword ptr [esp + 074h]
lea edx, [esp + 040h]
push edx
push esi
push ecx
mov ecx, eax
call near ptr CTask_86F334__constructor2
mov dword ptr [edi + 024h], eax
jmp near ptr loc_4bf99a
loc_4bf654:
xor eax, eax
mov dword ptr [edi + 024h], eax
jmp near ptr loc_4bf99a
loc_4bf65e:
test edi, edi
jne short loc_4bf68e
test esi, esi
jne short loc_4bf693
push 04Ch
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 070h], eax
test eax, eax
mov dword ptr [esp + 060h], 6
je near ptr loc_4bf5b2
mov edx, dword ptr [esp + 018h]
push edx
jmp near ptr loc_4bf943
loc_4bf68e:
mov esi, dword ptr [edi + 0Ch]
jmp short loc_4bf6a4
loc_4bf693:
mov eax, dword ptr [esi + 0Ch]
test eax, eax
je near ptr loc_4bf99a
mov esi, dword ptr [eax + 0460h]
loc_4bf6a4:
test esi, esi
je near ptr loc_4bf99a
mov eax, dword ptr ds:[unk_8d2edc]
test eax, eax
je near ptr loc_4bf76a
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [eax]
push ecx
call near ptr sub_5f7f10
add esp, 4
test al, al
je near ptr loc_4bf76a
push 1
lea edx, [esp + 070h]
push edx
mov edx, dword ptr [esp + 018h]
lea eax, [esp + 02Ch]
push eax
mov eax, dword ptr [edx]
lea ecx, [esp + 058h]
push ecx
push eax
call near ptr sub_6803a0
mov ebp, eax
add esp, 014h
test ebp, ebp
je short loc_4bf76a
mov esi, dword ptr [esp + 010h]
mov eax, dword ptr [esi]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
mov byte ptr [esp + 070h], 1
je short loc_4bf70d
lea eax, [ecx + 030h]
jmp short loc_4bf710
loc_4bf70d:
add eax, 4
loc_4bf710:
fld dword ptr [esp + 054h]
fsub dword ptr [eax + 8]
fcomp dword ptr ds:[unk_8d2f34]
fnstsw ax
test ah, 5
jp short loc_4bf729
mov byte ptr [esp + 070h], 2
loc_4bf729:
push 030h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 068h], eax
test eax, eax
mov dword ptr [esp + 060h], 4
je near ptr loc_4bf995
mov ecx, dword ptr [esp + 070h]
mov edx, dword ptr [esp + 06Ch]
push 1
push ecx
mov ecx, dword ptr [esp + 02Ch]
push edx
push ecx
lea edx, [esp + 05Ch]
push edx
push ebp
mov ecx, eax
call near ptr CTaskSimpleClimb__ctor
jmp near ptr loc_4bf997
loc_4bf76a:
mov al, byte ptr [esi + 036h]
mov edi, dword ptr [esp + 010h]
and al, 7
cmp al, 3
jne short loc_4bf7c6
mov ecx, dword ptr [edi]
push ecx
mov ecx, offset g_ikChainMan
call near ptr _ZN16IKChainManager_c9IsLookingEP4CPed
test al, al
jne short loc_4bf7b4
mov edx, dword ptr [edi]
push 0
push 3
push 01F4h
push 03E800000h
push 1
push 0
push 5
push 0BB8h
push esi
push edx
push offset aCompbldgcollre
mov ecx, offset g_ikChainMan
call near ptr _ZN16IKChainManager_c6LookAtEPcP4CPedP7CEntityiiP5RwV3dhfiih
loc_4bf7b4:
mov eax, dword ptr [edi]
mov eax, dword ptr [eax + 047Ch]
push 2
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
loc_4bf7c6:
push 04Ch
mov dword ptr [esp + 038h], 0
mov dword ptr [esp + 03Ch], 0
mov dword ptr [esp + 040h], 0
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 070h], eax
test eax, eax
mov dword ptr [esp + 060h], 5
je near ptr loc_4bf654
mov ecx, dword ptr [esp + 018h]
mov edx, dword ptr [esp + 014h]
push ecx
push ebx
push edx
mov edx, dword ptr [esp + 074h]
lea ecx, [esp + 040h]
push ecx
push esi
push edx
mov ecx, eax
call near ptr CTask_86F334__constructor2
mov dword ptr [edi + 024h], eax
jmp near ptr loc_4bf99a
loc_4bf821:
cmp ebp, edi
push 04Ch
je near ptr loc_4bf8bd
mov ebp, dword ptr [ebp + 010h]
cmp ebp, edi
je short loc_4bf884
mov dword ptr [esp + 038h], 0
mov dword ptr [esp + 03Ch], 0
mov dword ptr [esp + 040h], 0
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 070h], eax
cmp eax, edi
mov dword ptr [esp + 060h], 8
je near ptr loc_4bf995
mov ecx, dword ptr [esp + 014h]
push edi
push ebx
push ecx
mov ecx, dword ptr [esp + 074h]
lea edx, [esp + 040h]
push edx
push ebp
push ecx
mov ecx, eax
call near ptr CTask_86F334__constructor2
jmp near ptr loc_4bf997
loc_4bf884:
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 070h], eax
cmp eax, edi
mov dword ptr [esp + 060h], 9
je near ptr loc_4bf995
mov edx, dword ptr [esp + 014h]
push edi
push ebx
push edx
mov edx, dword ptr [esp + 074h]
lea ecx, [esp + 034h]
push ecx
push edx
mov ecx, eax
call near ptr CTask_86F334__constructor
jmp near ptr loc_4bf997
loc_4bf8bd:
mov eax, dword ptr [esp + 028h]
cmp eax, edi
je near ptr loc_4bf963
mov esi, dword ptr [eax + 0Ch]
cmp esi, edi
je short loc_4bf926
mov dword ptr [esp + 044h], 0
mov dword ptr [esp + 048h], 0
mov dword ptr [esp + 04Ch], 0
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 070h], eax
cmp eax, edi
mov dword ptr [esp + 060h], 0Ah
je near ptr loc_4bf5b2
mov ecx, dword ptr [esp + 014h]
push edi
push ebx
push ecx
mov ecx, dword ptr [esp + 074h]
lea edx, [esp + 04Ch]
push edx
push esi
push ecx
mov ecx, eax
call near ptr CTask_86F334__constructor2
mov edx, dword ptr [esp + 010h]
mov dword ptr [edx + 024h], eax
jmp short loc_4bf99a
loc_4bf926:
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 070h], eax
cmp eax, edi
mov dword ptr [esp + 060h], 0Bh
je near ptr loc_4bf5b2
push edi
loc_4bf943:
mov ecx, dword ptr [esp + 018h]
push ebx
push ecx
mov ecx, dword ptr [esp + 074h]
lea edx, [esp + 034h]
push edx
push ecx
mov ecx, eax
call near ptr CTask_86F334__constructor
mov edx, dword ptr [esp + 010h]
mov dword ptr [edx + 024h], eax
jmp short loc_4bf99a
loc_4bf963:
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 070h], eax
cmp eax, edi
mov dword ptr [esp + 060h], 0Ch
je short loc_4bf995
mov ecx, dword ptr [esp + 014h]
push edi
push ebx
push ecx
mov ecx, dword ptr [esp + 074h]
lea edx, [esp + 034h]
push edx
push ecx
mov ecx, eax
call near ptr CTask_86F334__constructor
jmp short loc_4bf997
loc_4bf995:
xor eax, eax
loc_4bf997:
mov dword ptr [esi + 024h], eax
loc_4bf99a:
pop esi
pop ebp
pop ebx
loc_4bf99d:
mov ecx, dword ptr [esp + 04Ch]
pop edi
mov dword ptr fs:[0], ecx
add esp, 054h
ret 0Ch
db 090h
.text ends
end
