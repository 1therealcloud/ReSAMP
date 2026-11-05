.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0CTaskSimplePause@@QAE@H@Z:near
extern CTaskComplexDestroyCar__ctor:near
extern CTaskComplexSmartFleeEntity__ctor:near
extern CTaskSimpleMoveAchieveHeading__ctor:near
extern CTaskSimpleShakeFist__ctor:near
extern CTask_86E7FC__constructor:near
extern CTask_86EAAC__constructor:near
extern CTask_86EADC__constructor:near
extern CTask_86EB6C__constructor:near
extern _ZN20CTaskComplexLeaveCarC2EP8CVehicleiibb:near
extern _ZN20CTaskComplexSequence7AddTaskEP5CTask:near
extern _ZN20CTaskComplexSequenceC2Ev:near
extern _ZN24CTaskComplexKillCriminalC2EP4CPedb:near
extern _ZN25CTaskComplexKillPedOnFootC2EP4CPedijjji:near
extern _ZN4CPed3SayEtjfhhh:near
extern _ZN5CTasknwEj:near
extern _ZN8CGeneral16LimitRadianAngleEf:near
extern _ZN8CGeneral27GetRadianAngleBetweenPointsEffff:near
extern _ZNK4CPed8IsPlayerEv:near
extern _eh_handler_4bcc30:near
extern _rand:near
extern random:near
extern sub_4bc3e0:near
extern unk_86f674:byte
extern unk_86f678:byte
extern unk_86fc7c:byte
extern unk_86fc80:byte
extern unk_c18cec:byte
extern unk_c18cf0:byte
public sub_4bcc30
public loc_4bccda
public loc_4bcce8
public loc_4bcd0a
public loc_4bcd37
public loc_4bcd39
public loc_4bcd4d
public loc_4bcda8
public loc_4bcdaa
public loc_4bcddd
public loc_4bcdea
public loc_4bcdfa
public loc_4bce55
public loc_4bce5a
public loc_4bce5c
public loc_4bce9a
public loc_4bceaa
public loc_4bcee2
public loc_4bcee4
public loc_4bcef7
public loc_4bcf11
public loc_4bcf4a
public loc_4bcf6f
public loc_4bcf71
public loc_4bcf93
public loc_4bcfb2
public loc_4bcff2
public loc_4bd008
public loc_4bd042
public loc_4bd04a
public loc_4bd0a1
public loc_4bd0b7
public loc_4bd0fd
public loc_4bd136
public loc_4bd171
public loc_4bd1b2
public loc_4bd21e
public loc_4bd230
public loc_4bd253
public loc_4bd255
public loc_4bd288
public loc_4bd295
public loc_4bd2a5
public loc_4bd300
public loc_4bd305
public loc_4bd307
public loc_4bd345
public loc_4bd355
public loc_4bd38d
public loc_4bd38f
public loc_4bd3a2
public loc_4bd3cc
public loc_4bd3ce
public loc_4bd3f4
public loc_4bd429
public loc_4bd442
public loc_4bd44d
public loc_4bd472
public loc_4bd474
public loc_4bd4a6
public loc_4bd4b3
public loc_4bd4c6
public loc_4bd521
public loc_4bd526
public loc_4bd528
public loc_4bd557
public loc_4bd58f
public loc_4bd591
public loc_4bd5cb
public loc_4bd5f0
public loc_4bd5f2
public loc_4bd628
public loc_4bd62a
public loc_4bd62e
public loc_4bd636
public loc_4bd661
public loc_4bd663
public loc_4bd689
public loc_4bd68a
.text segment byte public use32 'CODE'
sub_4bcc30:
push -1
push offset _eh_handler_4bcc30
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 014h
push ebp
push esi
mov esi, dword ptr [esp + 02Ch]
mov al, byte ptr [esi + 01Ch]
mov ebp, dword ptr [esi + 014h]
push edi
mov edi, dword ptr [esi + 018h]
mov dword ptr [esp + 0Ch], ecx
mov ecx, dword ptr [ecx]
mov dword ptr [esp + 010h], edi
mov byte ptr [esp + 030h], al
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
jne near ptr loc_4bd68a
push ebx
xor ebx, ebx
cmp edi, ebx
je near ptr loc_4bd689
mov ecx, dword ptr [edi + 0384h]
movzx edx, byte ptr [ecx + 0DEh]
add edx, 058h
cmp edx, 067h
jne short loc_4bcce8
push 040h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 034h], eax
cmp eax, ebx
mov dword ptr [esp + 02Ch], ebx
je short loc_4bccda
mov ecx, dword ptr ds:[unk_c18cf0]
mov edx, dword ptr ds:[unk_86f678]
push ecx
mov ecx, dword ptr ds:[unk_86f674]
push edx
mov edx, dword ptr ds:[unk_c18cec]
push ecx
push edx
push ebx
push ebp
mov ecx, eax
call near ptr CTaskComplexSmartFleeEntity__ctor
mov ecx, dword ptr [esp + 010h]
mov dword ptr [ecx + 024h], eax
jmp near ptr loc_4bd689
loc_4bccda:
mov ecx, dword ptr [esp + 010h]
xor eax, eax
mov dword ptr [ecx + 024h], eax
jmp near ptr loc_4bd689
loc_4bcce8:
mov ecx, dword ptr [esp + 010h]
mov eax, dword ptr [ecx]
mov edx, dword ptr [esp + 014h]
cmp dword ptr [edx + 0460h], eax
movsx edi, word ptr [esi + 0Eh]
mov dword ptr [esp + 01Ch], ebx
je short loc_4bcd0a
cmp dword ptr [edx + 0464h], eax
jne short loc_4bcd4d
loc_4bcd0a:
push 034h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 01Ch], eax
cmp eax, ebx
mov dword ptr [esp + 02Ch], 1
je short loc_4bcd37
mov edx, dword ptr [esp + 014h]
push 1
push ebx
push ebx
push ebx
push edx
mov ecx, eax
call near ptr _ZN20CTaskComplexLeaveCarC2EP8CVehicleiibb
jmp short loc_4bcd39
loc_4bcd37:
xor eax, eax
loc_4bcd39:
mov ecx, dword ptr [esp + 010h]
mov edx, dword ptr [esp + 014h]
mov dword ptr [esp + 02Ch], 0FFFFFFFFh
mov dword ptr [esp + 01Ch], eax
loc_4bcd4d:
cmp edi, 038Fh
mov dword ptr [ecx + 024h], ebx
jg near ptr loc_4bd0fd
je near ptr loc_4bd04a
sub edi, 0C8h
je near ptr loc_4bd042
sub edi, 01F4h
je near ptr loc_4bcfb2
sub edi, 2
jne near ptr loc_4bd636
push 040h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
cmp eax, ebx
mov dword ptr [esp + 02Ch], 012h
je short loc_4bcda8
mov ecx, eax
call near ptr _ZN20CTaskComplexSequenceC2Ev
mov edi, eax
jmp short loc_4bcdaa
loc_4bcda8:
xor edi, edi
loc_4bcdaa:
mov esi, dword ptr [esp + 010h]
mov dword ptr [esp + 02Ch], 0FFFFFFFFh
mov dword ptr [esi + 024h], edi
call near ptr _rand
and eax, 03FFh
cmp eax, 0200h
jle near ptr loc_4bceaa
mov eax, dword ptr [esi]
mov ecx, dword ptr [eax + 014h]
cmp ecx, ebx
lea esi, [ecx + 030h]
jne short loc_4bcddd
lea esi, [eax + 4]
loc_4bcddd:
mov ecx, dword ptr [eax + 014h]
cmp ecx, ebx
lea edx, [ecx + 030h]
jne short loc_4bcdea
lea edx, [eax + 4]
loc_4bcdea:
mov eax, dword ptr [ebp + 014h]
cmp eax, ebx
lea ecx, [eax + 030h]
jne short loc_4bce55
lea ecx, [ebp + 4]
lea eax, [ebp + 4]
loc_4bcdfa:
mov esi, dword ptr [esi + 4]
mov edx, dword ptr [edx]
mov ecx, dword ptr [ecx + 4]
push esi
push edx
mov edx, dword ptr [eax]
push ecx
push edx
call near ptr _ZN8CGeneral27GetRadianAngleBetweenPointsEffff
fstp dword ptr [esp + 028h]
mov eax, dword ptr [esp + 028h]
push eax
call near ptr _ZN8CGeneral16LimitRadianAngleEf
fstp dword ptr [esp + 02Ch]
push 018h
call near ptr _ZN5CTasknwEj
add esp, 018h
mov dword ptr [esp + 020h], eax
cmp eax, ebx
mov dword ptr [esp + 02Ch], 013h
je short loc_4bce5a
mov ecx, dword ptr ds:[unk_86fc80]
mov edx, dword ptr ds:[unk_86fc7c]
push ecx
mov ecx, dword ptr [esp + 01Ch]
push edx
push ecx
mov ecx, eax
call near ptr CTaskSimpleMoveAchieveHeading__ctor
jmp short loc_4bce5c
loc_4bce55:
add eax, 030h
jmp short loc_4bcdfa
loc_4bce5a:
xor eax, eax
loc_4bce5c:
or esi, 0FFFFFFFFh
push eax
mov ecx, edi
mov dword ptr [esp + 030h], esi
call near ptr _ZN20CTaskComplexSequence7AddTaskEP5CTask
push 010h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 020h], eax
cmp eax, ebx
mov dword ptr [esp + 02Ch], 014h
je short loc_4bce9a
mov ecx, eax
call near ptr CTaskSimpleShakeFist__ctor
push eax
mov ecx, edi
mov dword ptr [esp + 030h], esi
call near ptr _ZN20CTaskComplexSequence7AddTaskEP5CTask
jmp short loc_4bcef7
loc_4bce9a:
xor eax, eax
push eax
mov ecx, edi
mov dword ptr [esp + 030h], esi
call near ptr _ZN20CTaskComplexSequence7AddTaskEP5CTask
jmp short loc_4bcef7
loc_4bceaa:
push 018h
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 020h], esi
cmp esi, ebx
mov dword ptr [esp + 02Ch], 015h
je short loc_4bcee2
push 05DCh
push 01F4h
call near ptr random
add esp, 8
push eax
mov ecx, esi
call near ptr ??0CTaskSimplePause@@QAE@H@Z
jmp short loc_4bcee4
loc_4bcee2:
xor eax, eax
loc_4bcee4:
push eax
mov ecx, edi
mov dword ptr [esp + 030h], 0FFFFFFFFh
call near ptr _ZN20CTaskComplexSequence7AddTaskEP5CTask
or esi, 0FFFFFFFFh
loc_4bcef7:
mov edx, dword ptr [esp + 010h]
mov ecx, dword ptr [edx]
cmp ecx, ebx
je short loc_4bcf11
push ebx
push ebx
push ebx
push 03F800000h
push ebx
push 078h
call near ptr _ZN4CPed3SayEtjfhhh
loc_4bcf11:
cmp byte ptr [esp + 034h], bl
je short loc_4bcf4a
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 034h], eax
cmp eax, ebx
mov dword ptr [esp + 02Ch], 016h
je near ptr loc_4bd442
mov ecx, dword ptr [esp + 014h]
push ecx
mov ecx, eax
call near ptr CTask_86E7FC__constructor
mov dword ptr [esp + 02Ch], esi
jmp near ptr loc_4bd62e
loc_4bcf4a:
push 054h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 034h], eax
cmp eax, ebx
mov dword ptr [esp + 02Ch], 017h
je short loc_4bcf6f
push ebx
push ebp
mov ecx, eax
call near ptr CTask_86EB6C__constructor
jmp short loc_4bcf71
loc_4bcf6f:
xor eax, eax
loc_4bcf71:
push eax
mov ecx, edi
mov dword ptr [esp + 030h], esi
call near ptr _ZN20CTaskComplexSequence7AddTaskEP5CTask
push 050h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 034h], eax
mov dword ptr [esp + 02Ch], 018h
loc_4bcf93:
cmp eax, ebx
je near ptr loc_4bd442
mov edx, dword ptr [esp + 014h]
push ebx
push ebx
push edx
mov ecx, eax
call near ptr CTask_86EADC__constructor
mov dword ptr [esp + 02Ch], esi
jmp near ptr loc_4bd62e
loc_4bcfb2:
cmp byte ptr [esp + 034h], bl
push 050h
je short loc_4bd008
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 034h], eax
cmp eax, ebx
mov dword ptr [esp + 02Ch], 01Bh
je short loc_4bcff2
mov ecx, dword ptr [esp + 014h]
push ecx
mov ecx, eax
call near ptr CTask_86EAAC__constructor
mov edx, dword ptr [esp + 010h]
mov dword ptr [esp + 02Ch], 0FFFFFFFFh
mov dword ptr [edx + 024h], eax
jmp near ptr loc_4bd636
loc_4bcff2:
mov edx, dword ptr [esp + 010h]
xor eax, eax
mov dword ptr [esp + 02Ch], 0FFFFFFFFh
mov dword ptr [edx + 024h], eax
jmp near ptr loc_4bd636
loc_4bd008:
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 034h], eax
cmp eax, ebx
mov dword ptr [esp + 02Ch], 01Ch
je short loc_4bcff2
mov ecx, dword ptr [esp + 014h]
push ebx
push ebx
push ecx
mov ecx, eax
call near ptr CTask_86EADC__constructor
mov edx, dword ptr [esp + 010h]
mov dword ptr [esp + 02Ch], 0FFFFFFFFh
mov dword ptr [edx + 024h], eax
jmp near ptr loc_4bd636
loc_4bd042:
mov dword ptr [ecx + 024h], ebx
jmp near ptr loc_4bd636
loc_4bd04a:
cmp ebp, ebx
je short loc_4bd0b7
push 040h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 034h], eax
cmp eax, ebx
mov dword ptr [esp + 02Ch], 019h
je short loc_4bd0a1
mov ecx, dword ptr ds:[unk_c18cf0]
mov edx, dword ptr ds:[unk_86f678]
push ecx
mov ecx, dword ptr ds:[unk_86f674]
push edx
mov edx, dword ptr ds:[unk_c18cec]
push ecx
push edx
push ebx
push ebp
mov ecx, eax
call near ptr CTaskComplexSmartFleeEntity__ctor
mov ecx, dword ptr [esp + 010h]
mov dword ptr [esp + 02Ch], 0FFFFFFFFh
mov dword ptr [ecx + 024h], eax
jmp near ptr loc_4bd636
loc_4bd0a1:
mov ecx, dword ptr [esp + 010h]
xor eax, eax
mov dword ptr [esp + 02Ch], 0FFFFFFFFh
mov dword ptr [ecx + 024h], eax
jmp near ptr loc_4bd636
loc_4bd0b7:
cmp dword ptr [edx + 0460h], ebx
jne near ptr loc_4bd636
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 034h], eax
cmp eax, ebx
mov dword ptr [esp + 02Ch], 01Ah
je short loc_4bd0a1
mov edx, dword ptr [esp + 014h]
push edx
mov ecx, eax
call near ptr CTask_86E7FC__constructor
mov ecx, dword ptr [esp + 010h]
mov dword ptr [esp + 02Ch], 0FFFFFFFFh
mov dword ptr [ecx + 024h], eax
jmp near ptr loc_4bd636
loc_4bd0fd:
sub edi, 03E8h
je near ptr loc_4bd1b2
sub edi, 3
je short loc_4bd171
sub edi, 066h
jne near ptr loc_4bd636
cmp ebp, ebx
je near ptr loc_4bd636
mov ecx, ebp
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_4bd136
mov edx, dword ptr [esp + 010h]
mov dword ptr [edx + 024h], ebx
jmp near ptr loc_4bd636
loc_4bd136:
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 034h], eax
cmp eax, ebx
mov dword ptr [esp + 02Ch], 011h
je near ptr loc_4bd0a1
push ebx
push ebp
mov ecx, eax
call near ptr _ZN24CTaskComplexKillCriminalC2EP4CPedb
mov ecx, dword ptr [esp + 010h]
mov dword ptr [esp + 02Ch], 0FFFFFFFFh
mov dword ptr [ecx + 024h], eax
jmp near ptr loc_4bd636
loc_4bd171:
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 034h], eax
cmp eax, ebx
mov dword ptr [esp + 02Ch], 01Dh
je near ptr loc_4bd0a1
mov edx, dword ptr [esp + 014h]
push ebx
push ebx
push ebx
push edx
mov ecx, eax
call near ptr CTaskComplexDestroyCar__ctor
mov ecx, dword ptr [esp + 010h]
mov dword ptr [esp + 02Ch], 0FFFFFFFFh
mov dword ptr [ecx + 024h], eax
jmp near ptr loc_4bd636
loc_4bd1b2:
cmp ebp, ebx
je near ptr loc_4bd44d
push esi
mov esi, dword ptr [esp + 014h]
mov edx, dword ptr [esi]
push ebp
push edx
call near ptr sub_4bc3e0
add esp, 0Ch
test al, al
push 040h
jne short loc_4bd230
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 034h], eax
cmp eax, ebx
mov dword ptr [esp + 02Ch], 2
je short loc_4bd21e
mov ecx, dword ptr ds:[unk_c18cf0]
mov edx, dword ptr ds:[unk_86f678]
push ecx
mov ecx, dword ptr ds:[unk_86f674]
push edx
mov edx, dword ptr ds:[unk_c18cec]
push ecx
push edx
push ebx
push ebp
mov ecx, eax
call near ptr CTaskComplexSmartFleeEntity__ctor
mov dword ptr [esp + 02Ch], 0FFFFFFFFh
mov dword ptr [esi + 024h], eax
jmp near ptr loc_4bd636
loc_4bd21e:
xor eax, eax
mov dword ptr [esp + 02Ch], 0FFFFFFFFh
mov dword ptr [esi + 024h], eax
jmp near ptr loc_4bd636
loc_4bd230:
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 020h], eax
cmp eax, ebx
mov dword ptr [esp + 02Ch], 3
je short loc_4bd253
mov ecx, eax
call near ptr _ZN20CTaskComplexSequenceC2Ev
mov edi, eax
jmp short loc_4bd255
loc_4bd253:
xor edi, edi
loc_4bd255:
mov esi, dword ptr [esp + 010h]
mov dword ptr [esp + 02Ch], 0FFFFFFFFh
mov dword ptr [esi + 024h], edi
call near ptr _rand
and eax, 03FFh
cmp eax, 0200h
jle near ptr loc_4bd355
mov eax, dword ptr [esi]
mov ecx, dword ptr [eax + 014h]
cmp ecx, ebx
lea esi, [ecx + 030h]
jne short loc_4bd288
lea esi, [eax + 4]
loc_4bd288:
mov ecx, dword ptr [eax + 014h]
cmp ecx, ebx
lea edx, [ecx + 030h]
jne short loc_4bd295
lea edx, [eax + 4]
loc_4bd295:
mov eax, dword ptr [ebp + 014h]
cmp eax, ebx
lea ecx, [eax + 030h]
jne short loc_4bd300
lea ecx, [ebp + 4]
lea eax, [ebp + 4]
loc_4bd2a5:
mov esi, dword ptr [esi + 4]
mov edx, dword ptr [edx]
mov ecx, dword ptr [ecx + 4]
push esi
push edx
mov edx, dword ptr [eax]
push ecx
push edx
call near ptr _ZN8CGeneral27GetRadianAngleBetweenPointsEffff
fstp dword ptr [esp + 028h]
mov eax, dword ptr [esp + 028h]
push eax
call near ptr _ZN8CGeneral16LimitRadianAngleEf
fstp dword ptr [esp + 02Ch]
push 018h
call near ptr _ZN5CTasknwEj
add esp, 018h
mov dword ptr [esp + 020h], eax
cmp eax, ebx
mov dword ptr [esp + 02Ch], 4
je short loc_4bd305
mov ecx, dword ptr ds:[unk_86fc80]
mov edx, dword ptr ds:[unk_86fc7c]
push ecx
mov ecx, dword ptr [esp + 01Ch]
push edx
push ecx
mov ecx, eax
call near ptr CTaskSimpleMoveAchieveHeading__ctor
jmp short loc_4bd307
loc_4bd300:
add eax, 030h
jmp short loc_4bd2a5
loc_4bd305:
xor eax, eax
loc_4bd307:
or esi, 0FFFFFFFFh
push eax
mov ecx, edi
mov dword ptr [esp + 030h], esi
call near ptr _ZN20CTaskComplexSequence7AddTaskEP5CTask
push 010h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 020h], eax
cmp eax, ebx
mov dword ptr [esp + 02Ch], 5
je short loc_4bd345
mov ecx, eax
call near ptr CTaskSimpleShakeFist__ctor
push eax
mov ecx, edi
mov dword ptr [esp + 030h], esi
call near ptr _ZN20CTaskComplexSequence7AddTaskEP5CTask
jmp short loc_4bd3a2
loc_4bd345:
xor eax, eax
push eax
mov ecx, edi
mov dword ptr [esp + 030h], esi
call near ptr _ZN20CTaskComplexSequence7AddTaskEP5CTask
jmp short loc_4bd3a2
loc_4bd355:
push 018h
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 020h], esi
cmp esi, ebx
mov dword ptr [esp + 02Ch], 6
je short loc_4bd38d
push 05DCh
push 01F4h
call near ptr random
add esp, 8
push eax
mov ecx, esi
call near ptr ??0CTaskSimplePause@@QAE@H@Z
jmp short loc_4bd38f
loc_4bd38d:
xor eax, eax
loc_4bd38f:
push eax
mov ecx, edi
mov dword ptr [esp + 030h], 0FFFFFFFFh
call near ptr _ZN20CTaskComplexSequence7AddTaskEP5CTask
or esi, 0FFFFFFFFh
loc_4bd3a2:
push 038h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 020h], eax
cmp eax, ebx
mov dword ptr [esp + 02Ch], 7
je short loc_4bd3cc
push 1
push ebx
push ebx
push ebx
push esi
push ebp
mov ecx, eax
call near ptr _ZN25CTaskComplexKillPedOnFootC2EP4CPedijjji
jmp short loc_4bd3ce
loc_4bd3cc:
xor eax, eax
loc_4bd3ce:
push eax
mov ecx, edi
mov dword ptr [esp + 030h], esi
call near ptr _ZN20CTaskComplexSequence7AddTaskEP5CTask
mov edx, dword ptr [esp + 010h]
mov ecx, dword ptr [edx]
cmp ecx, ebx
je short loc_4bd3f4
push ebx
push ebx
push ebx
push 03F800000h
push ebx
push 078h
call near ptr _ZN4CPed3SayEtjfhhh
loc_4bd3f4:
cmp byte ptr [esp + 034h], bl
push 050h
je short loc_4bd429
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 034h], eax
cmp eax, ebx
mov dword ptr [esp + 02Ch], 8
je short loc_4bd442
mov ecx, dword ptr [esp + 014h]
push ecx
mov ecx, eax
call near ptr CTask_86EAAC__constructor
mov dword ptr [esp + 02Ch], esi
jmp near ptr loc_4bd62e
loc_4bd429:
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 034h], eax
mov dword ptr [esp + 02Ch], 9
jmp near ptr loc_4bcf93
loc_4bd442:
xor eax, eax
mov dword ptr [esp + 02Ch], esi
jmp near ptr loc_4bd62e
loc_4bd44d:
push 040h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 020h], eax
cmp eax, ebx
mov dword ptr [esp + 02Ch], 0Ah
je short loc_4bd472
mov ecx, eax
call near ptr _ZN20CTaskComplexSequenceC2Ev
mov edi, eax
jmp short loc_4bd474
loc_4bd472:
xor edi, edi
loc_4bd474:
mov esi, dword ptr [esp + 010h]
or ebp, 0FFFFFFFFh
mov dword ptr [esp + 02Ch], ebp
mov dword ptr [esi + 024h], edi
call near ptr _rand
and eax, 03FFh
cmp eax, 0200h
jle near ptr loc_4bd557
mov eax, dword ptr [esi]
mov ecx, dword ptr [eax + 014h]
cmp ecx, ebx
lea esi, [ecx + 030h]
jne short loc_4bd4a6
lea esi, [eax + 4]
loc_4bd4a6:
mov ecx, dword ptr [eax + 014h]
cmp ecx, ebx
lea edx, [ecx + 030h]
jne short loc_4bd4b3
lea edx, [eax + 4]
loc_4bd4b3:
db 0A1h,014h,00h,00h,00h ; mov eax, dword ptr [0x14]
cmp eax, ebx
lea ecx, [eax + 030h]
jne short loc_4bd521
mov ecx, 4
mov eax, ecx
loc_4bd4c6:
mov esi, dword ptr [esi + 4]
mov edx, dword ptr [edx]
mov ecx, dword ptr [ecx + 4]
push esi
push edx
mov edx, dword ptr [eax]
push ecx
push edx
call near ptr _ZN8CGeneral27GetRadianAngleBetweenPointsEffff
fstp dword ptr [esp + 028h]
mov eax, dword ptr [esp + 028h]
push eax
call near ptr _ZN8CGeneral16LimitRadianAngleEf
fstp dword ptr [esp + 02Ch]
push 018h
call near ptr _ZN5CTasknwEj
add esp, 018h
mov dword ptr [esp + 020h], eax
cmp eax, ebx
mov dword ptr [esp + 02Ch], 0Bh
je short loc_4bd526
mov ecx, dword ptr ds:[unk_86fc80]
mov edx, dword ptr ds:[unk_86fc7c]
push ecx
mov ecx, dword ptr [esp + 01Ch]
push edx
push ecx
mov ecx, eax
call near ptr CTaskSimpleMoveAchieveHeading__ctor
jmp short loc_4bd528
loc_4bd521:
add eax, 030h
jmp short loc_4bd4c6
loc_4bd526:
xor eax, eax
loc_4bd528:
push eax
mov ecx, edi
mov dword ptr [esp + 030h], ebp
call near ptr _ZN20CTaskComplexSequence7AddTaskEP5CTask
push 010h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 020h], eax
cmp eax, ebx
mov dword ptr [esp + 02Ch], 0Ch
je short loc_4bd58f
mov ecx, eax
call near ptr CTaskSimpleShakeFist__ctor
jmp short loc_4bd591
loc_4bd557:
push 018h
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 020h], esi
cmp esi, ebx
mov dword ptr [esp + 02Ch], 0Dh
je short loc_4bd58f
push 05DCh
push 01F4h
call near ptr random
add esp, 8
push eax
mov ecx, esi
call near ptr ??0CTaskSimplePause@@QAE@H@Z
jmp short loc_4bd591
loc_4bd58f:
xor eax, eax
loc_4bd591:
mov ecx, edi
push eax
mov dword ptr [esp + 030h], ebp
call near ptr _ZN20CTaskComplexSequence7AddTaskEP5CTask
cmp byte ptr [esp + 034h], bl
je short loc_4bd5cb
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 034h], eax
cmp eax, ebx
mov dword ptr [esp + 02Ch], 0Eh
je short loc_4bd628
mov edx, dword ptr [esp + 014h]
push edx
mov ecx, eax
call near ptr CTask_86E7FC__constructor
jmp short loc_4bd62a
loc_4bd5cb:
push 054h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 034h], eax
cmp eax, ebx
mov dword ptr [esp + 02Ch], 0Fh
je short loc_4bd5f0
push ebx
push ebx
mov ecx, eax
call near ptr CTask_86EB6C__constructor
jmp short loc_4bd5f2
loc_4bd5f0:
xor eax, eax
loc_4bd5f2:
push eax
mov ecx, edi
mov dword ptr [esp + 030h], ebp
call near ptr _ZN20CTaskComplexSequence7AddTaskEP5CTask
push 050h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 034h], eax
cmp eax, ebx
mov dword ptr [esp + 02Ch], 010h
je short loc_4bd628
mov ecx, dword ptr [esp + 014h]
push ebx
push ebx
push ecx
mov ecx, eax
call near ptr CTask_86EADC__constructor
jmp short loc_4bd62a
loc_4bd628:
xor eax, eax
loc_4bd62a:
mov dword ptr [esp + 02Ch], ebp
loc_4bd62e:
mov ecx, edi
push eax
call near ptr _ZN20CTaskComplexSequence7AddTaskEP5CTask
loc_4bd636:
cmp dword ptr [esp + 01Ch], ebx
je short loc_4bd689
push 040h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 034h], eax
cmp eax, ebx
mov dword ptr [esp + 02Ch], 01Eh
je short loc_4bd661
mov ecx, eax
call near ptr _ZN20CTaskComplexSequenceC2Ev
mov esi, eax
jmp short loc_4bd663
loc_4bd661:
xor esi, esi
loc_4bd663:
mov edx, dword ptr [esp + 01Ch]
push edx
mov ecx, esi
mov dword ptr [esp + 030h], 0FFFFFFFFh
call near ptr _ZN20CTaskComplexSequence7AddTaskEP5CTask
mov edi, dword ptr [esp + 010h]
mov eax, dword ptr [edi + 024h]
push eax
mov ecx, esi
call near ptr _ZN20CTaskComplexSequence7AddTaskEP5CTask
mov dword ptr [edi + 024h], esi
loc_4bd689:
pop ebx
loc_4bd68a:
mov ecx, dword ptr [esp + 020h]
pop edi
pop esi
pop ebp
mov dword ptr fs:[0], ecx
add esp, 020h
ret 0Ch
db 090h,090h
.text ends
end
