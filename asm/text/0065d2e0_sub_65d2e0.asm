.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0CTaskComplexCarDriveMission@@QAE@PAVCVehicle@@PAV2@IIM@Z:near
extern CTaskComplexFleeShooting__ctor:near
extern CTaskComplexGoToPointShooting__ctor:near
extern CTask_86E7FC__constructor:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN18CTaskComplexWanderC2Eihbf:near
extern _ZN5CTasknwEj:near
extern __vt__CTask_86F690:byte
extern _eh_handler_65d2e0:near
extern random:near
extern unk_858f9c:byte
extern unk_86fc94:byte
extern unk_86fcb0:byte
public sub_65d2e0
public loc_65d38b
public loc_65d38e
public loc_65d3d6
public loc_65d424
public loc_65d460
public loc_65d4bd
public loc_65d4cd
public loc_65d4cf
public loc_65d4e2
.text segment byte public use32 'CODE'
sub_65d2e0:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_65d2e0
push eax
mov dword ptr fs:[0], esp
sub esp, 0Ch
push esi
mov esi, ecx
mov ecx, dword ptr [esp + 020h]
xor eax, eax
cmp ecx, 0390h
push edi
jg near ptr loc_65d4bd
je near ptr loc_65d460
sub ecx, 02BEh
je near ptr loc_65d424
sub ecx, 016h
je near ptr loc_65d3d6
sub ecx, 0B1h
jne near ptr loc_65d4cf
push 038h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 024h], eax
test eax, eax
mov dword ptr [esp + 01Ch], 4
je near ptr loc_65d4cd
mov esi, dword ptr [esi + 050h]
movsx ecx, word ptr [esi + 022h]
mov edx, dword ptr [ecx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov ecx, dword ptr [edx + 014h]
mov edx, dword ptr [esi + 014h]
test edx, edx
fld dword ptr [ecx + 024h]
mov dword ptr [esp + 8], 0
mov dword ptr [esp + 0Ch], 0
mov dword ptr [esp + 010h], 0
je short loc_65d38b
add edx, 030h
jmp short loc_65d38e
loc_65d38b:
lea edx, [esi + 4]
loc_65d38e:
mov ecx, dword ptr ds:[unk_86fc94]
fadd dword ptr ds:[unk_858f9c]
mov edi, dword ptr [esp + 8]
push ecx
sub esp, 010h
fstp dword ptr [esp + 0Ch]
mov ecx, esp
mov dword ptr [ecx], edi
mov edi, dword ptr [esp + 020h]
mov dword ptr [ecx + 4], edi
mov edi, dword ptr [esp + 024h]
push esi
push edx
mov dword ptr [ecx + 8], edi
push 6
mov ecx, eax
call near ptr CTaskComplexGoToPointShooting__ctor
mov ecx, dword ptr [esp + 014h]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 018h
ret 8
loc_65d3d6:
push 02Ch
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 024h], eax
test eax, eax
mov dword ptr [esp + 01Ch], 2
je near ptr loc_65d4cd
mov edx, dword ptr [esp + 028h]
mov ecx, dword ptr [edx + 058Ch]
push 042200000h
push 3
push 1
push 0
push ecx
mov ecx, eax
call near ptr ??0CTaskComplexCarDriveMission@@QAE@PAVCVehicle@@PAV2@IIM@Z
mov ecx, dword ptr [esp + 014h]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 018h
ret 8
loc_65d424:
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 024h], eax
test eax, eax
mov dword ptr [esp + 01Ch], 3
je near ptr loc_65d4cd
mov edx, dword ptr [esi + 050h]
push edx
mov ecx, eax
call near ptr CTask_86E7FC__constructor
mov ecx, dword ptr [esp + 014h]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 018h
ret 8
loc_65d460:
push 028h
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 028h], esi
test esi, esi
mov dword ptr [esp + 01Ch], 1
je short loc_65d4cd
push 8
push 0
call near ptr random
add esp, 8
mov byte ptr [esp + 024h], al
mov eax, dword ptr ds:[unk_86fcb0]
mov ecx, dword ptr [esp + 024h]
push eax
push 0
push ecx
push 7
mov ecx, esi
call near ptr _ZN18CTaskComplexWanderC2Eihbf
mov dword ptr [esi], offset __vt__CTask_86F690
mov eax, esi
mov ecx, dword ptr [esp + 014h]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 018h
ret 8
loc_65d4bd:
cmp ecx, 03A0h
je short loc_65d4e2
cmp ecx, 0516h
jne short loc_65d4cf
loc_65d4cd:
xor eax, eax
loc_65d4cf:
mov ecx, dword ptr [esp + 014h]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 018h
ret 8
loc_65d4e2:
push 054h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 024h], eax
test eax, eax
mov dword ptr [esp + 01Ch], 0
je short loc_65d4cd
mov edx, dword ptr [esi + 02Ch]
mov ecx, dword ptr [esi + 028h]
push edx
mov edx, dword ptr [esi + 048h]
push ecx
mov ecx, dword ptr [esi + 044h]
push edx
mov edx, dword ptr [esi + 01Ch]
push ecx
mov ecx, dword ptr [esi + 020h]
push edx
xor edx, edx
mov dl, byte ptr [esi + 024h]
push ecx
mov ecx, dword ptr [esi + 0Ch]
push edx
push ecx
mov ecx, eax
call near ptr CTaskComplexFleeShooting__ctor
mov ecx, dword ptr [esp + 014h]
pop edi
mov dword ptr fs:[0], ecx
pop esi
add esp, 018h
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
