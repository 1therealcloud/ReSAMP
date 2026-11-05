.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplexSmartFleeEntity__ctor:near
extern CTask_86E7A4__constructor:near
extern CTask_86E7A4__destructor:near
extern _ZN10FxSystem_c13GetPlayStatusEv:near
extern _ZN11CTaskSimpleC2Ev:near
extern _ZN11CTaskSimpleD2Ev:near
extern _ZN20CTaskComplexLeaveCarC2EP8CVehicleiibb:near
extern _ZN20CTaskComplexLeaveCarD2Ev:near
extern _ZN20CTaskComplexSequence7AddTaskEP5CTask:near
extern _ZN20CTaskComplexSequenceC2Ev:near
extern _ZN20CTaskComplexSequenceD2Ev:near
extern _ZN5CTasknwEj:near
extern _ZNK16CPedIntelligence14FindTaskByTypeEi:near
extern _ZTV15CTaskSimpleNone:byte
extern __ftol2:near
extern _eh_handler_5f90a0:near
extern _rand:near
extern random:near
extern sub_5f7540:near
extern unk_858b14:byte
extern unk_85ab78:byte
extern unk_86f674:byte
extern unk_86f678:byte
extern unk_c18cf0:byte
public sub_5f90a0
public loc_5f90d8
public loc_5f90e0
public loc_5f910e
public loc_5f9129
public loc_5f9144
public loc_5f914c
public loc_5f91e1
public loc_5f91e3
public loc_5f9235
public loc_5f9237
public loc_5f92aa
public loc_5f935a
public loc_5f93b0
public loc_5f93b2
public loc_5f9407
public loc_5f9409
public loc_5f947e
public loc_5f94eb
.text segment byte public use32 'CODE'
sub_5f90a0:
push -1
push offset _eh_handler_5f90a0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 0F0h
mov eax, dword ptr [esp + 0104h]
push ebx
push ebp
push esi
xor ebx, ebx
lea ecx, [eax + 0Ch]
push edi
lea ebp, [eax + 030h]
mov dword ptr [esp + 010h], ebx
mov dword ptr [esp + 014h], ecx
jmp short loc_5f90e0
loc_5f90d8:
mov eax, dword ptr [esp + 0114h]
nop
loc_5f90e0:
mov edx, dword ptr [esp + 014h]
mov edi, dword ptr [edx]
test edi, edi
je near ptr loc_5f94eb
mov esi, dword ptr [edi + 058Ch]
test esi, esi
je short loc_5f910e
mov ecx, dword ptr [edi + 046Ch]
test ch, 1
je short loc_5f910e
mov eax, dword ptr [eax + 028h]
cmp esi, dword ptr [eax + 058Ch]
je short loc_5f9144
loc_5f910e:
mov ecx, dword ptr [edi + 047Ch]
push 02CEh
call near ptr _ZNK16CPedIntelligence14FindTaskByTypeEi
test eax, eax
je short loc_5f9129
mov esi, dword ptr [eax + 0Ch]
test esi, esi
jne short loc_5f914c
loc_5f9129:
mov ecx, dword ptr [edi + 047Ch]
push 02BCh
call near ptr _ZNK16CPedIntelligence14FindTaskByTypeEi
test eax, eax
je near ptr loc_5f94eb
mov esi, dword ptr [eax + 0Ch]
loc_5f9144:
test esi, esi
je near ptr loc_5f94eb
loc_5f914c:
mov eax, dword ptr [esi + 0384h]
movzx eax, byte ptr [eax + 0DEh]
add eax, 058h
cmp eax, 067h
je near ptr loc_5f935a
cmp eax, 068h
je near ptr loc_5f935a
mov ecx, dword ptr [esi + 057Ch]
test ecx, ecx
je near ptr loc_5f92aa
call near ptr _ZN10FxSystem_c13GetPlayStatusEv
test eax, eax
jne near ptr loc_5f92aa
push 0FAh
push 0FFFFFF06h
call near ptr random
add esp, 8
lea ecx, [esp + 04Ch]
lea ebx, [eax + ebx*1 + 01F4h]
call near ptr _ZN20CTaskComplexSequenceC2Ev
push 034h
mov dword ptr [esp + 010Ch], 6
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
test eax, eax
mov byte ptr [esp + 0108h], 7
je short loc_5f91e1
push 0
push 0
push ebx
push 0
push esi
mov ecx, eax
call near ptr _ZN20CTaskComplexLeaveCarC2EP8CVehicleiibb
jmp short loc_5f91e3
loc_5f91e1:
xor eax, eax
loc_5f91e3:
push eax
lea ecx, [esp + 050h]
mov byte ptr [esp + 010Ch], 6
call near ptr _ZN20CTaskComplexSequence7AddTaskEP5CTask
push 040h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
test eax, eax
mov byte ptr [esp + 0108h], 8
je short loc_5f9235
mov ecx, dword ptr ds:[unk_c18cf0]
mov edx, dword ptr ds:[unk_86f678]
push ecx
mov ecx, dword ptr ds:[unk_86f674]
push edx
push ecx
push 041700000h
push 0
push esi
mov ecx, eax
call near ptr CTaskComplexSmartFleeEntity__ctor
jmp short loc_5f9237
loc_5f9235:
xor eax, eax
loc_5f9237:
push eax
lea ecx, [esp + 050h]
mov byte ptr [esp + 010Ch], 6
call near ptr _ZN20CTaskComplexSequence7AddTaskEP5CTask
lea ecx, [esp + 024h]
call near ptr _ZN11CTaskSimpleC2Ev
mov esi, offset _ZTV15CTaskSimpleNone
mov dword ptr [esp + 024h], esi
push 0
push -1
lea edx, [ebp + 0Ch]
push edx
lea eax, [esp + 058h]
push eax
push edi
mov ecx, ebp
mov byte ptr [esp + 011Ch], 9
call near ptr sub_5f7540
lea ecx, [esp + 024h]
mov byte ptr [esp + 0108h], 6
mov dword ptr [esp + 024h], esi
call near ptr _ZN11CTaskSimpleD2Ev
lea ecx, [esp + 04Ch]
mov dword ptr [esp + 0108h], 0FFFFFFFFh
call near ptr _ZN20CTaskComplexSequenceD2Ev
mov ebx, dword ptr [esp + 010h]
jmp near ptr loc_5f94eb
loc_5f92aa:
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_85ab78]
call near ptr __ftol2
mov ecx, eax
push 0
mov eax, ebx
sub eax, ecx
push 0
add eax, 0FAh
push eax
push 0
push esi
lea ecx, [esp + 0E0h]
call near ptr _ZN20CTaskComplexLeaveCarC2EP8CVehicleiibb
lea ecx, [esp + 02Ch]
mov dword ptr [esp + 0108h], 0Ah
call near ptr _ZN11CTaskSimpleC2Ev
mov esi, offset _ZTV15CTaskSimpleNone
mov dword ptr [esp + 02Ch], esi
push 0
push -1
lea edx, [ebp + 0Ch]
push edx
lea eax, [esp + 0D8h]
push eax
push edi
mov ecx, ebp
mov byte ptr [esp + 011Ch], 0Bh
call near ptr sub_5f7540
lea ecx, [esp + 02Ch]
mov byte ptr [esp + 0108h], 0Ah
mov dword ptr [esp + 02Ch], esi
call near ptr _ZN11CTaskSimpleD2Ev
lea ecx, [esp + 0CCh]
mov dword ptr [esp + 0108h], 0FFFFFFFFh
call near ptr _ZN20CTaskComplexLeaveCarD2Ev
jmp near ptr loc_5f94eb
loc_5f935a:
mov ecx, dword ptr [esi + 057Ch]
test ecx, ecx
je near ptr loc_5f947e
call near ptr _ZN10FxSystem_c13GetPlayStatusEv
test eax, eax
jne near ptr loc_5f947e
lea ecx, [esp + 08Ch]
call near ptr _ZN20CTaskComplexSequenceC2Ev
push 010h
mov dword ptr [esp + 010Ch], 0
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
test eax, eax
mov byte ptr [esp + 0108h], 1
je short loc_5f93b0
push esi
mov ecx, eax
call near ptr CTask_86E7A4__constructor
jmp short loc_5f93b2
loc_5f93b0:
xor eax, eax
loc_5f93b2:
push eax
lea ecx, [esp + 090h]
mov byte ptr [esp + 010Ch], 0
call near ptr _ZN20CTaskComplexSequence7AddTaskEP5CTask
push 040h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
test eax, eax
mov byte ptr [esp + 0108h], 2
je short loc_5f9407
mov ecx, dword ptr ds:[unk_c18cf0]
mov edx, dword ptr ds:[unk_86f678]
push ecx
mov ecx, dword ptr ds:[unk_86f674]
push edx
push ecx
push 041700000h
push 0
push esi
mov ecx, eax
call near ptr CTaskComplexSmartFleeEntity__ctor
jmp short loc_5f9409
loc_5f9407:
xor eax, eax
loc_5f9409:
push eax
lea ecx, [esp + 090h]
mov byte ptr [esp + 010Ch], 0
call near ptr _ZN20CTaskComplexSequence7AddTaskEP5CTask
lea ecx, [esp + 01Ch]
call near ptr _ZN11CTaskSimpleC2Ev
mov esi, offset _ZTV15CTaskSimpleNone
mov dword ptr [esp + 01Ch], esi
push 0
push -1
lea edx, [ebp + 0Ch]
push edx
lea eax, [esp + 098h]
push eax
push edi
mov ecx, ebp
mov byte ptr [esp + 011Ch], 3
call near ptr sub_5f7540
lea ecx, [esp + 01Ch]
mov byte ptr [esp + 0108h], 0
mov dword ptr [esp + 01Ch], esi
call near ptr _ZN11CTaskSimpleD2Ev
lea ecx, [esp + 08Ch]
mov dword ptr [esp + 0108h], 0FFFFFFFFh
call near ptr _ZN20CTaskComplexSequenceD2Ev
jmp short loc_5f94eb
loc_5f947e:
push esi
lea ecx, [esp + 040h]
call near ptr CTask_86E7A4__constructor
lea ecx, [esp + 034h]
mov dword ptr [esp + 0108h], 4
call near ptr _ZN11CTaskSimpleC2Ev
mov esi, offset _ZTV15CTaskSimpleNone
mov dword ptr [esp + 034h], esi
push 0
push -1
lea ecx, [ebp + 0Ch]
push ecx
lea edx, [esp + 048h]
push edx
push edi
mov ecx, ebp
mov byte ptr [esp + 011Ch], 5
call near ptr sub_5f7540
lea ecx, [esp + 034h]
mov byte ptr [esp + 0108h], 4
mov dword ptr [esp + 034h], esi
call near ptr _ZN11CTaskSimpleD2Ev
lea ecx, [esp + 03Ch]
mov dword ptr [esp + 0108h], 0FFFFFFFFh
call near ptr CTask_86E7A4__destructor
loc_5f94eb:
mov edx, dword ptr [esp + 014h]
add ebx, 01F4h
add edx, 4
cmp ebx, 0DACh
mov dword ptr [esp + 014h], edx
mov dword ptr [esp + 010h], ebx
jl near ptr loc_5f90d8
mov ecx, dword ptr [esp + 0100h]
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
mov dword ptr fs:[0], ecx
add esp, 0FCh
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
