.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0CTaskSimpleScratchHead@@QAE@XZ:near
extern ThePaths:byte
extern _ZN18CTaskComplexWander13CreateSubTaskEPK4CPedi:near
extern _ZN18CTaskSimpleRunAnimC2E12AssocGroupId11AnimationIdfb:near
extern _ZN20CTaskComplexSequence7AddTaskEP5CTask:near
extern _ZN20CTaskComplexSequenceC2Ev:near
extern _ZN20CTaskSimpleGoToPointC2EiRK7CVectorfbb:near
extern _ZN21CTaskSimpleStandStillC2Eibbf:near
extern _ZN24CTaskSimpleCarDriveTimedC2EP8CVehiclei:near
extern _ZN42CTaskComplexCrossRoadLookAndAchieveHeadingC2Eif:near
extern _ZN5CTasknwEj:near
extern _ZNK18CTaskComplexWander20ComputeTargetHeadingEPK4CPed:near
extern _eh_handler_674140:near
extern dummy_669F30:near
extern sub_44d480:near
extern sub_44d790:near
extern sub_669f60:near
public _ZN18CTaskComplexWander17CreateNextSubTaskEP4CPed
public loc_67418f
public loc_6741a5
public loc_6741bb
public loc_6741ff
public loc_674211
public loc_67423b
public loc_67425a
public loc_674290
public loc_6742fd
public loc_6742ff
public loc_674337
public loc_674339
public loc_67437c
public loc_67437e
public loc_6743ad
public loc_6743af
public loc_674410
public loc_674423
public loc_674458
public loc_67448c
public loc_6744e0
public loc_6744f3
public loc_6744fa
public loc_674538
public loc_67453c
public loc_67453d
public loc_674544
public loc_674546
.text segment byte public use32 'CODE'
_ZN18CTaskComplexWander17CreateNextSubTaskEP4CPed:
push -1
mov eax, dword ptr fs:[0]
push offset _eh_handler_674140
push eax
mov dword ptr fs:[0], esp
sub esp, 010h
push ebx
push ebp
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
push edi
xor edi, edi
call dword ptr [eax + 010h]
cmp eax, 01A5h
jg near ptr loc_67423b
je short loc_6741bb
sub eax, 0E1h
je short loc_6741a5
sub eax, 2
je short loc_67418f
sub eax, 011h
je near ptr loc_67425a
jmp near ptr loc_674546
loc_67418f:
mov ecx, dword ptr [esp + 030h]
push 0384h
push ecx
mov ecx, esi
call near ptr _ZN18CTaskComplexWander13CreateSubTaskEPK4CPedi
jmp near ptr loc_674544
loc_6741a5:
mov edx, dword ptr [esp + 030h]
push 0384h
push edx
mov ecx, esi
call near ptr _ZN18CTaskComplexWander13CreateSubTaskEPK4CPedi
jmp near ptr loc_674544
loc_6741bb:
mov cl, byte ptr [esi + 010h]
mov ebp, dword ptr [esp + 030h]
mov edx, dword ptr [esi]
lea eax, [esi + 010h]
inc cl
mov byte ptr [eax], cl
xor ecx, ecx
mov cl, byte ptr [eax]
push eax
lea edi, [esi + 01Ch]
push edi
lea ebx, [esi + 018h]
push ebx
push ecx
push ebp
mov ecx, esi
call dword ptr [edx + 038h]
db 066h,081h,03Fh,0FFh,0FFh ; cmp word ptr [edi], 0xffff
je short loc_674211
db 066h,081h,03Bh,0FFh,0FFh ; cmp word ptr [ebx], 0xffff
je short loc_674211
mov ax, word ptr [edi]
cmp ax, word ptr [ebx]
jne short loc_6741ff
mov cx, word ptr [edi + 2]
cmp cx, word ptr [ebx + 2]
je short loc_674211
loc_6741ff:
push 0384h
push ebp
mov ecx, esi
call near ptr _ZN18CTaskComplexWander13CreateSubTaskEPK4CPedi
jmp near ptr loc_674544
loc_674211:
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 030h], eax
test eax, eax
mov dword ptr [esp + 028h], 022h
je near ptr loc_674538
mov ecx, eax
call near ptr ??0CTaskSimpleScratchHead@@QAE@XZ
jmp near ptr loc_674544
loc_67423b:
sub eax, 02C0h
je near ptr loc_6744fa
sub eax, 0Fh
je near ptr loc_6744f3
sub eax, 0B5h
jne near ptr loc_674546
loc_67425a:
mov al, byte ptr [esi + 024h]
test al, 8
je short loc_674290
and al, 0F7h
push 020h
mov byte ptr [esi + 024h], al
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 030h], eax
test eax, eax
mov dword ptr [esp + 028h], 0Bh
je near ptr loc_674538
mov ecx, eax
call near ptr ??0CTaskSimpleScratchHead@@QAE@XZ
jmp near ptr loc_674544
loc_674290:
mov eax, dword ptr [esp + 030h]
mov edx, dword ptr [esi]
push eax
mov ecx, esi
call dword ptr [edx + 034h]
mov ecx, dword ptr [esp + 030h]
mov ebx, dword ptr [esi + 018h]
mov edx, dword ptr [esi]
lea eax, [esi + 010h]
push eax
movzx eax, byte ptr [eax]
lea ebp, [esi + 01Ch]
push ebp
lea edi, [esi + 018h]
push edi
push eax
push ecx
mov ecx, esi
mov dword ptr [esp + 024h], ebx
call dword ptr [edx + 038h]
cmp word ptr [ebp], bx
jne near ptr loc_674423
mov dx, word ptr [ebp + 2]
cmp dx, word ptr [esp + 012h]
jne near ptr loc_674423
push 040h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 010h], eax
test eax, eax
mov dword ptr [esp + 028h], 0Ch
je short loc_6742fd
mov ecx, eax
call near ptr _ZN20CTaskComplexSequenceC2Ev
mov edi, eax
jmp short loc_6742ff
loc_6742fd:
xor edi, edi
loc_6742ff:
or ebx, 0FFFFFFFFh
push 020h
mov dword ptr [esp + 02Ch], ebx
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 010h], eax
test eax, eax
mov dword ptr [esp + 028h], 0Dh
je short loc_674337
push 041000000h
push 0
push 0
push 01F4h
mov ecx, eax
call near ptr _ZN21CTaskSimpleStandStillC2Eibbf
jmp short loc_674339
loc_674337:
xor eax, eax
loc_674339:
push eax
mov ecx, edi
mov dword ptr [esp + 02Ch], ebx
call near ptr _ZN20CTaskComplexSequence7AddTaskEP5CTask
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 010h], eax
test eax, eax
mov dword ptr [esp + 028h], 0Eh
je short loc_67437c
mov ecx, dword ptr [esp + 030h]
mov edx, dword ptr [ecx + 04D4h]
push 0
push 040800000h
push 4
push edx
mov ecx, eax
call near ptr _ZN18CTaskSimpleRunAnimC2E12AssocGroupId11AnimationIdfb
jmp short loc_67437e
loc_67437c:
xor eax, eax
loc_67437e:
push eax
mov ecx, edi
mov dword ptr [esp + 02Ch], ebx
call near ptr _ZN20CTaskComplexSequence7AddTaskEP5CTask
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 010h], eax
test eax, eax
mov dword ptr [esp + 028h], 0Fh
je short loc_6743ad
mov ecx, eax
call near ptr ??0CTaskSimpleScratchHead@@QAE@XZ
jmp short loc_6743af
loc_6743ad:
xor eax, eax
loc_6743af:
push eax
mov ecx, edi
mov dword ptr [esp + 02Ch], ebx
call near ptr _ZN20CTaskComplexSequence7AddTaskEP5CTask
mov ecx, dword ptr [esp + 030h]
push ebp
lea eax, [esp + 018h]
push eax
push ecx
mov ecx, esi
call near ptr sub_669f60
push 030h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 030h], eax
test eax, eax
mov dword ptr [esp + 028h], 010h
je short loc_674410
mov edx, dword ptr [esi + 014h]
push 0
push 0
push edx
mov edx, dword ptr [esi + 0Ch]
lea ecx, [esp + 020h]
push ecx
push edx
mov ecx, eax
call near ptr _ZN20CTaskSimpleGoToPointC2EiRK7CVectorfbb
push eax
mov ecx, edi
mov dword ptr [esp + 02Ch], ebx
call near ptr _ZN20CTaskComplexSequence7AddTaskEP5CTask
jmp near ptr loc_674546
loc_674410:
xor eax, eax
push eax
mov ecx, edi
mov dword ptr [esp + 02Ch], ebx
call near ptr _ZN20CTaskComplexSequence7AddTaskEP5CTask
jmp near ptr loc_674546
loc_674423:
mov ecx, esi
call near ptr dummy_669F30
test al, al
jne short loc_674458
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 030h], eax
test eax, eax
mov dword ptr [esp + 028h], 016h
je near ptr loc_674538
mov ecx, eax
call near ptr ??0CTaskSimpleScratchHead@@QAE@XZ
jmp near ptr loc_674544
loc_674458:
mov al, byte ptr [esi + 024h]
mov bl, 1
db 084h,0C3h ; test bl, al
je short loc_6744e0
mov eax, dword ptr [ebp]
mov ecx, dword ptr [edi]
push eax
push ecx
mov ecx, offset ThePaths
call near ptr sub_44d480
test al, al
je short loc_67448c
mov edx, dword ptr [esp + 030h]
push 0E1h
push edx
mov ecx, esi
call near ptr _ZN18CTaskComplexWander13CreateSubTaskEPK4CPedi
jmp near ptr loc_674544
loc_67448c:
test byte ptr [esi + 024h], bl
je short loc_6744e0
mov eax, dword ptr [ebp]
mov ecx, dword ptr [edi]
push eax
push ecx
mov ecx, offset ThePaths
call near ptr sub_44d790
test al, al
je short loc_6744e0
push 014h
call near ptr _ZN5CTasknwEj
mov edi, eax
add esp, 4
mov dword ptr [esp + 010h], edi
test edi, edi
mov dword ptr [esp + 028h], 01Bh
je short loc_674538
mov edx, dword ptr [esp + 030h]
push edx
mov ecx, esi
call near ptr _ZNK18CTaskComplexWander20ComputeTargetHeadingEPK4CPed
push ecx
fstp dword ptr [esp]
push 07D0h
mov ecx, edi
call near ptr _ZN42CTaskComplexCrossRoadLookAndAchieveHeadingC2Eif
jmp short loc_674544
loc_6744e0:
mov eax, dword ptr [esp + 030h]
push 0384h
push eax
mov ecx, esi
call near ptr _ZN18CTaskComplexWander13CreateSubTaskEPK4CPedi
jmp short loc_674544
loc_6744f3:
mov eax, dword ptr [esp + 030h]
push eax
jmp short loc_67453d
loc_6744fa:
mov edi, dword ptr [esp + 030h]
mov eax, dword ptr [edi + 046Ch]
test ah, 1
je short loc_67453c
push 070h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 030h], eax
test eax, eax
mov dword ptr [esp + 028h], 1
je short loc_674538
mov ecx, dword ptr [edi + 058Ch]
push 07D0h
push ecx
mov ecx, eax
call near ptr _ZN24CTaskSimpleCarDriveTimedC2EP8CVehiclei
jmp short loc_674544
loc_674538:
xor eax, eax
jmp short loc_674544
loc_67453c:
push edi
loc_67453d:
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 024h]
loc_674544:
mov edi, eax
loc_674546:
mov ecx, dword ptr [esp + 020h]
mov eax, edi
pop edi
pop esi
pop ebp
pop ebx
mov dword ptr fs:[0], ecx
add esp, 01Ch
ret 4
db 090h,090h,090h
.text ends
end
