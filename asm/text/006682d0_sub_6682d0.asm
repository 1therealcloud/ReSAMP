.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0CTaskSimplePause@@QAE@H@Z:near
extern CVector__Sub:near
extern _ZN20CTaskComplexLeaveCarC2EP8CVehicleiibb:near
extern _ZN20CTaskSimpleGoToPointC2EiRK7CVectorfbb:near
extern _ZN21CTaskSimpleStandStillC2Eibbf:near
extern _ZN5CTasknwEj:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _eh_handler_6682d0:near
extern dotProduct:near
extern fOne:byte
extern sub_668250:near
extern unk_858b40:byte
extern unk_858b8c:byte
extern unk_858c58:byte
extern unk_8599d0:byte
public sub_6682d0
public loc_668349
public loc_668389
public loc_6683cd
public loc_6683d5
public loc_668419
public loc_66841b
public loc_66842f
public loc_66845d
public loc_668482
public loc_6684bf
public loc_6684c6
public loc_6684dc
public loc_668519
public loc_66851b
public loc_668527
public loc_668536
public loc_668540
public loc_668551
.text segment byte public use32 'CODE'
sub_6682d0:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_6682d0
push eax
mov eax, dword ptr [esp + 010h]
mov dword ptr fs:[0], esp
sub esp, 0Ch
cmp eax, 02C0h
push esi
mov esi, ecx
jg near ptr loc_6684bf
je near ptr loc_668482
sub eax, 0CAh
je near ptr loc_66845d
dec eax
jne near ptr loc_6684c6
test byte ptr [esi + 024h], 2
je near ptr loc_66842f
mov ecx, dword ptr [esi + 8]
test ecx, ecx
je near ptr loc_66842f
mov eax, dword ptr [ecx]
call dword ptr [eax + 010h]
cmp eax, 0384h
jne near ptr loc_66842f
push edi
mov edi, dword ptr [esp + 028h]
mov eax, dword ptr [edi + 014h]
test eax, eax
lea ecx, [eax + 030h]
jne short loc_668349
lea ecx, [edi + 4]
loc_668349:
add eax, 010h
push eax
push ecx
add esi, 010h
lea ecx, [esp + 010h]
push esi
push ecx
call near ptr CVector__Sub
add esp, 0Ch
push eax
call near ptr dotProduct
fstp dword ptr [esp + 030h]
fld dword ptr [edi + 04DCh]
add esp, 8
fcomp dword ptr ds:[unk_858c58]
fnstsw ax
test ah, 5
jp short loc_668389
mov dword ptr [esp + 028h], 041000000h
jmp short loc_6683d5
loc_668389:
fld dword ptr [esp + 028h]
fcomp dword ptr ds:[unk_858c58]
fnstsw ax
test ah, 041h
jne short loc_6683cd
fld dword ptr [edi + 04DCh]
fmul dword ptr ds:[unk_858b8c]
fdivr dword ptr [esp + 028h]
fsub dword ptr ds:[fOne]
fmul dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fdivr dword ptr ds:[unk_858b40]
fst dword ptr [esp + 028h]
fcomp dword ptr ds:[unk_8599d0]
fnstsw ax
test ah, 041h
jne short loc_6683d5
loc_6683cd:
mov dword ptr [esp + 028h], 041800000h
loc_6683d5:
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 024h], eax
test eax, eax
mov dword ptr [esp + 01Ch], 2
pop edi
je short loc_668419
mov edx, dword ptr [esp + 024h]
push edx
push 1
push 0
push 07D0h
mov ecx, eax
call near ptr _ZN21CTaskSimpleStandStillC2Eibbf
mov edx, eax
pop esi
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr fs:[0], ecx
add esp, 018h
ret 8
loc_668419:
xor eax, eax
loc_66841b:
mov edx, eax
pop esi
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr fs:[0], ecx
add esp, 018h
ret 8
loc_66842f:
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 024h], eax
test eax, eax
mov dword ptr [esp + 018h], 3
je short loc_668419
push 041000000h
push 0
push 0
push 1
mov ecx, eax
call near ptr _ZN21CTaskSimpleStandStillC2Eibbf
jmp short loc_66841b
loc_66845d:
push 018h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 024h], eax
test eax, eax
mov dword ptr [esp + 018h], 4
je short loc_668419
push 1
mov ecx, eax
call near ptr ??0CTaskSimplePause@@QAE@H@Z
jmp short loc_66841b
loc_668482:
push 034h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 020h], eax
test eax, eax
mov dword ptr [esp + 018h], 0
je near ptr loc_668419
mov ecx, dword ptr [esp + 024h]
mov edx, dword ptr [ecx + 058Ch]
push 0
push 1
push 0
push 0
push edx
mov ecx, eax
call near ptr _ZN20CTaskComplexLeaveCarC2EP8CVehicleiibb
jmp near ptr loc_66841b
loc_6684bf:
cmp eax, 0384h
je short loc_6684dc
loc_6684c6:
xor edx, edx
mov eax, edx
pop esi
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr fs:[0], ecx
add esp, 018h
ret 8
loc_6684dc:
push 030h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 020h], eax
test eax, eax
mov dword ptr [esp + 018h], 1
je short loc_668519
mov edx, dword ptr [esi + 01Ch]
xor ecx, ecx
mov cl, byte ptr [esi + 024h]
and ecx, 0FFFFFF01h
push ecx
push 0
push edx
mov edx, dword ptr [esi + 0Ch]
lea ecx, [esi + 010h]
push ecx
push edx
mov ecx, eax
call near ptr _ZN20CTaskSimpleGoToPointC2EiRK7CVectorfbb
jmp short loc_66851b
loc_668519:
xor eax, eax
loc_66851b:
test byte ptr [esi + 024h], 8
mov edx, eax
je short loc_668527
or byte ptr [eax + 020h], 010h
loc_668527:
mov ecx, dword ptr [esi + 0Ch]
cmp ecx, 6
jne short loc_668536
push 04CBEBC20h
jmp short loc_668540
loc_668536:
cmp ecx, 7
jne short loc_668551
push 041200000h
loc_668540:
mov ecx, dword ptr [esi + 020h]
push ecx
mov ecx, dword ptr [esp + 02Ch]
push ecx
mov ecx, esi
push eax
call near ptr sub_668250
loc_668551:
mov ecx, dword ptr [esp + 010h]
mov eax, edx
pop esi
mov dword ptr fs:[0], ecx
add esp, 018h
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
