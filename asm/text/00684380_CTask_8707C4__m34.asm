.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTask_8706A0__constructor:near
extern _ZN15CTaskSimpleChatC2Ei:near
extern _ZN20CTaskComplexSequence7AddTaskEP5CTask:near
extern _ZN20CTaskComplexSequenceC2Ev:near
extern _ZN21CTaskSimpleStandStillC2Eibbf:near
extern _ZN35CTaskComplexTurnToFaceEntityOrCoordC2EP7CEntityff:near
extern _ZN5CTasknwEj:near
extern _ZNK16CPedIntelligence14FindTaskByTypeEi:near
extern __ftol2:near
extern _eh_handler_684380:near
extern fOne:byte
extern unk_858b88:byte
extern unk_859a94:byte
extern unk_86fc7c:byte
extern unk_8707fc:byte
extern unk_b613e8:byte
extern unk_b613f8:byte
extern unk_b613fa:byte
public CTask_8707C4__m34
public loc_6843c1
public loc_6843c3
public loc_6843fd
public loc_6843ff
public loc_68448f
public loc_6844cf
public loc_684505
public loc_684507
public loc_68454c
public loc_684557
public loc_684584
public loc_684586
public loc_6845cb
public loc_6845d6
public loc_684601
public loc_684603
public loc_68463f
public loc_68466c
public loc_68466e
public loc_6846a1
public loc_6846a3
public loc_6846a7
.text segment byte public use32 'CODE'
CTask_8707C4__m34:
push -1
push offset _eh_handler_684380
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push ebx
push ebp
push esi
push edi
push 040h
mov esi, ecx
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 010h], eax
test eax, eax
mov dword ptr [esp + 01Ch], 0
je short loc_6843c1
mov ecx, eax
call near ptr _ZN20CTaskComplexSequenceC2Ev
mov edi, eax
jmp short loc_6843c3
loc_6843c1:
xor edi, edi
loc_6843c3:
or ebx, 0FFFFFFFFh
push 028h
mov dword ptr [esp + 020h], ebx
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 010h], eax
test eax, eax
mov dword ptr [esp + 01Ch], 1
je short loc_6843fd
mov ecx, dword ptr ds:[unk_86fc7c]
mov edx, dword ptr [esi + 038h]
push 03A83126Fh
push ecx
push edx
mov ecx, eax
call near ptr _ZN35CTaskComplexTurnToFaceEntityOrCoordC2EP7CEntityff
jmp short loc_6843ff
loc_6843fd:
xor eax, eax
loc_6843ff:
push eax
mov ecx, edi
mov dword ptr [esp + 020h], ebx
call near ptr _ZN20CTaskComplexSequence7AddTaskEP5CTask
movsx eax, byte ptr [esi + 05Bh]
shl eax, 4
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
fadd dword ptr [esi + 048h]
fadd dword ptr [esi + 044h]
fadd dword ptr [esi + 040h]
call near ptr __ftol2
and eax, 07Fh
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858b88]
fld dword ptr ds:[fOne]
fsub st(0), st(1)
fstp dword ptr [esp + 010h]
fmul dword ptr ds:[unk_859a94]
fadd dword ptr ds:[unk_8707fc]
call near ptr __ftol2
fld dword ptr [esp + 010h]
fmul dword ptr ds:[unk_859a94]
mov ebp, eax
fadd dword ptr ds:[unk_8707fc]
call near ptr __ftol2
mov ebx, eax
mov al, byte ptr [esi + 058h]
test al, al
jne short loc_68448f
mov ecx, dword ptr [esi + 038h]
mov ecx, dword ptr [ecx + 047Ch]
push 04B4h
call near ptr _ZNK16CPedIntelligence14FindTaskByTypeEi
mov dl, byte ptr [eax + 074h]
mov byte ptr [esi + 074h], dl
loc_68448f:
mov al, byte ptr [esi + 074h]
test al, al
je near ptr loc_6845d6
movsx eax, byte ptr [esi + 05Bh]
lea ecx, [eax*4]
mov edx, offset unk_b613f8
sub edx, ecx
mov bx, word ptr [edx]
mov edx, offset unk_b613fa
sub edx, ecx
mov bp, word ptr [edx]
movsx edx, word ptr ds:[unk_b613e8]
mov ecx, 3
sub ecx, eax
cmp ecx, edx
jne short loc_6844cf
mov byte ptr [esi + 05Bh], 0
loc_6844cf:
mov al, byte ptr [esi + 058h]
test al, al
push 020h
je short loc_684557
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 010h], eax
test eax, eax
mov dword ptr [esp + 01Ch], 2
je short loc_684505
movsx ecx, byte ptr [esi + 05Bh]
mov edx, dword ptr [esi + 038h]
push ebx
push ecx
push edx
push 1
mov ecx, eax
call near ptr CTask_8706A0__constructor
jmp short loc_684507
loc_684505:
xor eax, eax
loc_684507:
or ebp, 0FFFFFFFFh
push eax
mov ecx, edi
mov dword ptr [esp + 020h], ebp
call near ptr _ZN20CTaskComplexSequence7AddTaskEP5CTask
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 010h], eax
test eax, eax
mov dword ptr [esp + 01Ch], 3
je short loc_68454c
movsx ecx, byte ptr [esi + 05Bh]
mov edx, dword ptr [esi + 038h]
push ebx
push ecx
push edx
push 0
mov ecx, eax
call near ptr CTask_8706A0__constructor
mov dword ptr [esp + 01Ch], ebp
jmp near ptr loc_6846a7
loc_68454c:
xor eax, eax
mov dword ptr [esp + 01Ch], ebp
jmp near ptr loc_6846a7
loc_684557:
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 010h], eax
test eax, eax
mov dword ptr [esp + 01Ch], 4
je short loc_684584
movsx ecx, byte ptr [esi + 05Bh]
mov edx, dword ptr [esi + 038h]
push ebp
push ecx
push edx
push 0
mov ecx, eax
call near ptr CTask_8706A0__constructor
jmp short loc_684586
loc_684584:
xor eax, eax
loc_684586:
or ebx, 0FFFFFFFFh
push eax
mov ecx, edi
mov dword ptr [esp + 020h], ebx
call near ptr _ZN20CTaskComplexSequence7AddTaskEP5CTask
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 010h], eax
test eax, eax
mov dword ptr [esp + 01Ch], 5
je short loc_6845cb
movsx ecx, byte ptr [esi + 05Bh]
mov edx, dword ptr [esi + 038h]
push ebp
push ecx
push edx
push 1
mov ecx, eax
call near ptr CTask_8706A0__constructor
mov dword ptr [esp + 01Ch], ebx
jmp near ptr loc_6846a7
loc_6845cb:
xor eax, eax
mov dword ptr [esp + 01Ch], ebx
jmp near ptr loc_6846a7
loc_6845d6:
mov al, byte ptr [esi + 058h]
test al, al
je short loc_68463f
push 034h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 010h], eax
test eax, eax
mov dword ptr [esp + 01Ch], 6
je short loc_684601
push ebp
mov ecx, eax
call near ptr _ZN15CTaskSimpleChatC2Ei
jmp short loc_684603
loc_684601:
xor eax, eax
loc_684603:
or esi, 0FFFFFFFFh
push eax
mov ecx, edi
mov dword ptr [esp + 020h], esi
call near ptr _ZN20CTaskComplexSequence7AddTaskEP5CTask
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 010h], eax
test eax, eax
mov dword ptr [esp + 01Ch], 7
je short loc_6846a1
push 041000000h
push 0
push 0
push ebx
mov ecx, eax
call near ptr _ZN21CTaskSimpleStandStillC2Eibbf
jmp short loc_6846a3
loc_68463f:
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 010h], eax
test eax, eax
mov dword ptr [esp + 01Ch], 8
je short loc_68466c
push 041000000h
push 0
push 0
push ebp
mov ecx, eax
call near ptr _ZN21CTaskSimpleStandStillC2Eibbf
jmp short loc_68466e
loc_68466c:
xor eax, eax
loc_68466e:
or esi, 0FFFFFFFFh
push eax
mov ecx, edi
mov dword ptr [esp + 020h], esi
call near ptr _ZN20CTaskComplexSequence7AddTaskEP5CTask
push 034h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 010h], eax
test eax, eax
mov dword ptr [esp + 01Ch], 9
je short loc_6846a1
push ebx
mov ecx, eax
call near ptr _ZN15CTaskSimpleChatC2Ei
jmp short loc_6846a3
loc_6846a1:
xor eax, eax
loc_6846a3:
mov dword ptr [esp + 01Ch], esi
loc_6846a7:
mov ecx, edi
push eax
call near ptr _ZN20CTaskComplexSequence7AddTaskEP5CTask
mov ecx, dword ptr [esp + 014h]
mov eax, edi
pop edi
pop esi
pop ebp
pop ebx
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
