.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPlaceable__getTopVector:near
extern CTaskComplexMoveGoToPointAndStandStill__ctor:near
extern CTask_wander__constructor:near
extern _ZN12CTaskManager7SetTaskEP5CTaskib:near
extern _ZN21CTaskSimpleStandStillC2Eibbf:near
extern _ZN35CTaskComplexTurnToFaceEntityOrCoordC2EP7CEntityff:near
extern _ZN5CTasknwEj:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN8CGeneral24GetNodeHeadingFromVectorEff:near
extern _ZNK12CTaskManager20FindActiveTaskByTypeEi:near
extern _eh_handler_683ad0:near
extern dummy_66B150:near
extern fZero:byte
extern sub_44e480:near
extern sub_681fe0:near
extern sub_6822b0:near
extern unk_858b38:byte
extern unk_862cd0:byte
extern unk_86fc7c:byte
extern unk_86fc80:byte
extern unk_86fcdc:byte
extern unk_870750:byte
public _ZN19CTaskComplexPartner17CreateNextSubTaskEP4CPed
public loc_683b4e
public loc_683c02
public loc_683c04
public loc_683c34
public loc_683c38
public loc_683c4e
public loc_683c6d
public loc_683c9a
public loc_683cb0
public loc_683cbd
public loc_683cd9
public loc_683cdc
public loc_683d4c
public loc_683d4e
public loc_683dbd
public loc_683dc5
public loc_683e39
public loc_683e60
public loc_683e7e
public loc_683eaf
public loc_683ebd
public loc_683edb
public loc_683efa
public loc_683f49
public loc_683f7b
public loc_683fd6
public loc_684018
public loc_68408c
public loc_6840aa
public loc_6840ac
.text segment byte public use32 'CODE'
_ZN19CTaskComplexPartner17CreateNextSubTaskEP4CPed:
push -1
mov eax, dword ptr fs:[0]
push offset _eh_handler_683ad0
push eax
mov dword ptr fs:[0], esp
sub esp, 020h
push ebx
push ebp
push esi
mov esi, ecx
mov eax, dword ptr [esi + 038h]
test eax, eax
push edi
je near ptr loc_6840aa
mov ecx, dword ptr [esi + 034h]
mov eax, dword ptr [eax + 047Ch]
push ecx
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager20FindActiveTaskByTypeEi
test eax, eax
je near ptr loc_6840aa
mov ebp, dword ptr [esp + 040h]
cmp dword ptr [eax + 038h], ebp
jne near ptr loc_6840aa
mov al, byte ptr [esi + 059h]
cmp al, 6
jne short loc_683b4e
mov al, byte ptr [esi + 06Eh]
test al, al
je near ptr loc_6840aa
mov al, byte ptr [esi + 05Bh]
test al, al
je near ptr loc_6840aa
dec al
mov byte ptr [esi + 05Bh], al
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 034h]
jmp near ptr loc_6840ac
loc_683b4e:
cmp al, 5
jne near ptr loc_683e39
mov al, byte ptr [esi + 05Dh]
test al, al
jne near ptr loc_683c6d
mov ecx, esi
call near ptr sub_6822b0
cmp eax, 5
jl near ptr loc_683c38
mov eax, dword ptr [ebp + 047Ch]
mov edi, dword ptr [eax + 014h]
test edi, edi
je near ptr loc_683c34
mov edx, dword ptr [edi]
mov ecx, edi
call dword ptr [edx + 010h]
cmp eax, 0390h
jne near ptr loc_683c34
mov eax, dword ptr [edi]
mov ecx, edi
call dword ptr [eax + 02Ch]
test eax, eax
jne near ptr loc_683c34
lea ecx, [esp + 024h]
push ecx
mov ecx, ebp
call near ptr CPlaceable__getTopVector
lea edx, [esp + 018h]
push edx
mov ecx, ebp
mov edi, eax
call near ptr CPlaceable__getTopVector
fld dword ptr [eax + 4]
fchs
sub esp, 8
fstp dword ptr [esp + 4]
fld dword ptr [edi]
fchs
fstp dword ptr [esp]
call near ptr _ZN8CGeneral24GetNodeHeadingFromVectorEff
push 038h
movzx edi, ax
call near ptr _ZN5CTasknwEj
add esp, 0Ch
mov dword ptr [esp + 040h], eax
test eax, eax
mov dword ptr [esp + 038h], 0
je short loc_683c02
push 1
push edi
push 4
mov ecx, eax
call near ptr CTask_wander__constructor
mov edi, eax
jmp short loc_683c04
loc_683c02:
xor edi, edi
loc_683c04:
mov eax, dword ptr ds:[unk_86fcdc]
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add ecx, eax
push ecx
mov ecx, edi
mov dword ptr [esp + 03Ch], 0FFFFFFFFh
call near ptr dummy_66B150
mov ebp, dword ptr [ebp + 047Ch]
push 0
push 4
push edi
lea ecx, [ebp + 4]
call near ptr _ZN12CTaskManager7SetTaskEP5CTaskib
loc_683c34:
mov byte ptr [esi + 059h], 6
loc_683c38:
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 040h], eax
mov dword ptr [esp + 038h], 1
loc_683c4e:
test eax, eax
je near ptr loc_6840aa
push 041000000h
push 0
push 0
push 032h
mov ecx, eax
call near ptr _ZN21CTaskSimpleStandStillC2Eibbf
jmp near ptr loc_6840ac
loc_683c6d:
cmp byte ptr [esi + 05Ah], 1
jne short loc_683cb0
mov ecx, esi
call near ptr sub_6822b0
cmp eax, 6
push 020h
jne short loc_683c9a
mov byte ptr [esi + 059h], al
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 040h], eax
mov dword ptr [esp + 038h], 2
jmp short loc_683c4e
loc_683c9a:
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 040h], eax
mov dword ptr [esp + 038h], 3
jmp short loc_683c4e
loc_683cb0:
mov edi, dword ptr [ebp + 014h]
test edi, edi
lea eax, [edi + 030h]
jne short loc_683cbd
lea eax, [ebp + 4]
loc_683cbd:
mov edx, dword ptr [eax]
mov eax, dword ptr [eax + 4]
mov dword ptr [esp + 028h], eax
mov eax, dword ptr [esi + 038h]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
mov dword ptr [esp + 024h], edx
je short loc_683cd9
lea eax, [ecx + 030h]
jmp short loc_683cdc
loc_683cd9:
add eax, 4
loc_683cdc:
mov edx, dword ptr [eax + 4]
fld dword ptr [esp + 028h]
mov ecx, dword ptr [eax]
mov dword ptr [esp + 01Ch], edx
fsub dword ptr [esp + 01Ch]
fld dword ptr [esp + 024h]
mov dword ptr [esp + 018h], ecx
fsub dword ptr [esp + 018h]
fstp dword ptr [esp + 010h]
fst dword ptr [esp + 014h]
fld dword ptr [esp + 010h]
fmul dword ptr [esp + 010h]
fld st(1)
fmul st(0), st(2)
faddp st(1), st(0)
fstp st(1)
fsqrt
fcom dword ptr ds:[unk_862cd0]
fnstsw ax
test ah, 041h
jne short loc_683d4c
fcomp dword ptr ds:[unk_870750]
fnstsw ax
test ah, 5
jp short loc_683d4e
push 020h
mov byte ptr [esi + 059h], 6
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 040h], eax
mov dword ptr [esp + 038h], 4
jmp near ptr loc_683c4e
loc_683d4c:
fstp st(0)
loc_683d4e:
lea ecx, [esp + 010h]
call near ptr sub_44e480
fld dword ptr [esp + 014h]
fadd dword ptr [esp + 01Ch]
fld dword ptr [esp + 010h]
fadd dword ptr [esp + 018h]
fxch st(1)
fsub dword ptr [esp + 028h]
fstp dword ptr [esp + 040h]
mov eax, dword ptr [esp + 040h]
mov dword ptr [esp + 014h], eax
fsub dword ptr [esp + 024h]
fst dword ptr [esp + 010h]
fld st(0)
fmulp st(1), st(0)
fld dword ptr [esp + 040h]
fmul dword ptr [esp + 040h]
faddp st(1), st(0)
fsqrt
fcomp dword ptr ds:[unk_858b38]
fnstsw ax
test ah, 041h
jne short loc_683dbd
lea ecx, [esp + 010h]
call near ptr sub_44e480
fld dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858b38]
fld dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858b38]
jmp short loc_683dc5
loc_683dbd:
fld dword ptr [esp + 010h]
fld dword ptr [esp + 014h]
loc_683dc5:
mov ecx, edi
mov edx, dword ptr [ecx]
mov eax, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [esp + 024h], edx
fld dword ptr [esp + 024h]
fmul st(0), st(2)
mov dword ptr [esp + 028h], eax
fld dword ptr [esp + 028h]
add edi, 010h
mov edx, dword ptr [edi]
fmul st(0), st(2)
mov eax, dword ptr [edi + 4]
mov dword ptr [esp + 02Ch], ecx
mov ecx, dword ptr [edi + 8]
faddp st(1), st(0)
mov dword ptr [esp + 018h], edx
mov dword ptr [esp + 01Ch], eax
fstp dword ptr [ebp + 04D8h]
fld dword ptr [esp + 018h]
push 020h
fmul st(0), st(2)
mov dword ptr [esp + 024h], ecx
fld dword ptr [esp + 020h]
fmul st(0), st(2)
faddp st(1), st(0)
fstp dword ptr [ebp + 04DCh]
fstp st(0)
fstp st(0)
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 040h], eax
mov dword ptr [esp + 038h], 5
jmp near ptr loc_683c4e
loc_683e39:
cmp al, 4
jne near ptr loc_683efa
mov ecx, esi
call near ptr sub_6822b0
cmp eax, 4
je short loc_683eaf
cmp eax, 5
je short loc_683eaf
mov al, byte ptr [esi + 05Ah]
or bl, 0FFh
db 03Ah,0C3h ; cmp al, bl
jne short loc_683e60
mov byte ptr [esi + 05Ah], 1
loc_683e60:
mov edx, dword ptr [esi + 038h]
mov ecx, dword ptr [esi + 034h]
mov eax, dword ptr [edx + 047Ch]
push ecx
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager20FindActiveTaskByTypeEi
cmp byte ptr [eax + 05Ah], bl
jne short loc_683e7e
mov byte ptr [eax + 05Ah], 0
loc_683e7e:
add esi, 04Ch
mov ecx, dword ptr [esi]
add eax, 040h
mov dword ptr [eax], ecx
mov edx, dword ptr [esi + 4]
mov dword ptr [eax + 4], edx
mov ecx, dword ptr [esi + 8]
push 020h
mov dword ptr [eax + 8], ecx
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 040h], eax
mov dword ptr [esp + 038h], 7
jmp near ptr loc_683c4e
loc_683eaf:
mov al, byte ptr [esi + 05Ah]
or bl, 0FFh
db 03Ah,0C3h ; cmp al, bl
jne short loc_683ebd
mov byte ptr [esi + 05Ah], 0
loc_683ebd:
mov edx, dword ptr [esi + 038h]
mov ecx, dword ptr [esi + 034h]
mov eax, dword ptr [edx + 047Ch]
push ecx
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager20FindActiveTaskByTypeEi
cmp byte ptr [eax + 05Ah], bl
jne short loc_683edb
mov byte ptr [eax + 05Ah], 1
loc_683edb:
push 020h
mov byte ptr [esi + 059h], 5
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 040h], eax
mov dword ptr [esp + 038h], 6
jmp near ptr loc_683c4e
loc_683efa:
cmp al, 3
jne short loc_683f7b
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
call dword ptr [eax + 010h]
cmp eax, 0387h
jne short loc_683f49
push 028h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 040h], eax
test eax, eax
mov dword ptr [esp + 038h], 8
je near ptr loc_6840aa
mov ecx, dword ptr ds:[unk_86fc80]
mov edx, dword ptr ds:[unk_86fc7c]
push ecx
mov ecx, dword ptr [esi + 038h]
push edx
push ecx
mov ecx, eax
call near ptr _ZN35CTaskComplexTurnToFaceEntityOrCoordC2EP7CEntityff
jmp near ptr loc_6840ac
loc_683f49:
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [ecx]
call dword ptr [edx + 010h]
cmp eax, 0398h
jne near ptr loc_6840aa
push 020h
mov byte ptr [esi + 059h], 4
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 040h], eax
mov dword ptr [esp + 038h], 9
jmp near ptr loc_683c4e
loc_683f7b:
mov bl, 2
db 03Ah,0C3h ; cmp al, bl
jne near ptr loc_684018
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
call dword ptr [eax + 010h]
cmp eax, 0CBh
jne near ptr loc_6840aa
fld dword ptr [esi + 040h]
lea edi, [esi + 040h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_683fd6
fld dword ptr [esi + 044h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_683fd6
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 040h], eax
mov dword ptr [esp + 038h], 0Ah
jmp near ptr loc_683c4e
loc_683fd6:
push 028h
mov byte ptr [esi + 059h], 3
mov word ptr [esi + 070h], 0
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 040h], eax
test eax, eax
mov dword ptr [esp + 038h], 0Bh
je near ptr loc_6840aa
push 1
push 0
push 0
push 03DCCCCCDh
push edi
push 4
mov ecx, eax
call near ptr CTaskComplexMoveGoToPointAndStandStill__ctor
jmp near ptr loc_6840ac
loc_684018:
cmp al, 1
jne near ptr loc_6840aa
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [ecx]
call dword ptr [edx + 010h]
cmp eax, 0CBh
jne short loc_6840aa
mov al, byte ptr [esi + 058h]
test al, al
je short loc_68408c
lea edi, [esi + 04Ch]
push edi
lea eax, [esi + 040h]
push eax
push ebp
mov ecx, esi
call near ptr sub_681fe0
mov ecx, dword ptr [esi + 038h]
mov eax, dword ptr [ecx + 047Ch]
mov ecx, dword ptr [esi + 034h]
push ecx
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager20FindActiveTaskByTypeEi
mov edx, dword ptr [edi]
add eax, 040h
mov dword ptr [eax], edx
mov ecx, dword ptr [edi + 4]
mov dword ptr [eax + 4], ecx
mov edx, dword ptr [edi + 8]
mov dword ptr [eax + 8], edx
push 020h
mov byte ptr [esi + 059h], bl
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 040h], eax
mov dword ptr [esp + 038h], 0Ch
jmp near ptr loc_683c4e
loc_68408c:
push 020h
mov byte ptr [esi + 059h], bl
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 040h], eax
mov dword ptr [esp + 038h], 0Dh
jmp near ptr loc_683c4e
loc_6840aa:
xor eax, eax
loc_6840ac:
mov ecx, dword ptr [esp + 030h]
pop edi
pop esi
pop ebp
pop ebx
mov dword ptr fs:[0], ecx
add esp, 02Ch
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
