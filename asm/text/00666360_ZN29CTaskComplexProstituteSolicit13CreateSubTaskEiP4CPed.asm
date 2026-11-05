.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0CTaskComplexCarDrive@@QAE@PAVCVehicle@@@Z:near
extern CTask_86EADC__constructor:near
extern CTask_86FBB4__constructor:near
extern _Z6InvertRK7CMatrixRS_:near
extern _ZN20CTaskComplexLeaveCarC2EP8CVehicleiibb:near
extern _ZN21CTaskSimpleStandStillC2Eibbf:near
extern _ZN35CTaskComplexTurnToFaceEntityOrCoordC2EP7CEntityff:near
extern _ZN5CTasknwEj:near
extern _ZN7CMatrixD2Ev:near
extern _ZmlRK7CMatrixRK7CVector:near
extern _eh_handler_666360:near
extern sub_64e740:near
extern unk_86fc28:byte
extern unk_86fc2c:byte
extern unk_86fc30:byte
extern unk_86fc7c:byte
extern unk_86fc80:byte
public _ZN29CTaskComplexProstituteSolicit13CreateSubTaskEiP4CPed
public loc_6663f1
public loc_66642b
public loc_666460
public loc_6664a5
public loc_6664ac
public loc_6664f8
public loc_66656b
public loc_66658c
public loc_66658f
public loc_6665ea
public loc_6665f2
public loc_666657
public loc_666659
public loc_66667c
.text segment byte public use32 'CODE'
_ZN29CTaskComplexProstituteSolicit13CreateSubTaskEiP4CPed:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_666360
push eax
mov dword ptr fs:[0], esp
sub esp, 088h
push esi
mov esi, ecx
mov ecx, dword ptr [esp + 09Ch]
push edi
xor edi, edi
xor eax, eax
cmp ecx, 02D5h
jg near ptr loc_6664ac
je near ptr loc_666460
sub ecx, 0CBh
je near ptr loc_66642b
sub ecx, 01F1h
je short loc_6663f1
sub ecx, 4
jne near ptr loc_66667c
push 034h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 8], eax
cmp eax, edi
mov dword ptr [esp + 098h], edi
je near ptr loc_6664a5
mov ecx, dword ptr [esi + 0Ch]
mov edx, dword ptr [ecx + 058Ch]
push edi
push 1
push edi
push edi
push edx
mov ecx, eax
call near ptr _ZN20CTaskComplexLeaveCarC2EP8CVehicleiibb
jmp near ptr loc_66667c
loc_6663f1:
push 050h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 8], eax
cmp eax, edi
mov dword ptr [esp + 098h], 5
je near ptr loc_6664a5
mov ecx, dword ptr [esi + 0Ch]
mov edx, dword ptr [ecx + 058Ch]
push edi
push 8
push edx
mov ecx, eax
call near ptr CTask_86EADC__constructor
jmp near ptr loc_66667c
loc_66642b:
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 8], eax
cmp eax, edi
mov dword ptr [esp + 098h], 4
je short loc_6664a5
push 041000000h
push edi
push edi
push 01388h
mov ecx, eax
call near ptr _ZN21CTaskSimpleStandStillC2Eibbf
jmp near ptr loc_66667c
loc_666460:
xor eax, eax
mov ax, word ptr [esi + 02Ch]
push 024h
and eax, 0FFFDh
or eax, 1
mov word ptr [esi + 02Ch], ax
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 8], eax
cmp eax, edi
mov dword ptr [esp + 098h], 6
je short loc_6664a5
mov ecx, dword ptr [esi + 0Ch]
mov edx, dword ptr [ecx + 058Ch]
push edx
mov ecx, eax
call near ptr ??0CTaskComplexCarDrive@@QAE@PAVCVehicle@@@Z
jmp near ptr loc_66667c
loc_6664a5:
xor eax, eax
jmp near ptr loc_66667c
loc_6664ac:
sub ecx, 038Bh
je short loc_6664f8
sub ecx, 0Dh
jne near ptr loc_66667c
push 028h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 8], eax
cmp eax, edi
mov dword ptr [esp + 098h], 3
je short loc_6664a5
mov ecx, dword ptr ds:[unk_86fc80]
mov edx, dword ptr ds:[unk_86fc7c]
push ecx
mov ecx, dword ptr [esi + 0Ch]
push edx
push ecx
mov ecx, eax
call near ptr _ZN35CTaskComplexTurnToFaceEntityOrCoordC2EP7CEntityff
jmp near ptr loc_66667c
loc_6664f8:
mov dword ptr [esp + 088h], edi
mov dword ptr [esp + 08Ch], edi
mov edx, dword ptr [esi + 0Ch]
mov eax, dword ptr [edx + 058Ch]
mov eax, dword ptr [eax + 014h]
lea ecx, [esp + 048h]
push ecx
push eax
mov dword ptr [esp + 0A0h], 1
call near ptr _Z6InvertRK7CMatrixRS_
mov edx, dword ptr [esi + 0Ch]
mov eax, dword ptr [edx + 058Ch]
push 0Ah
push eax
lea ecx, [esp + 01Ch]
push ecx
call near ptr sub_64e740
mov edx, dword ptr [esi + 0Ch]
mov eax, dword ptr [edx + 058Ch]
push 8
push eax
lea ecx, [esp + 034h]
push ecx
call near ptr sub_64e740
mov edx, dword ptr [esp + 0C4h]
mov eax, dword ptr [edx + 014h]
add esp, 020h
cmp eax, edi
lea ecx, [eax + 030h]
jne short loc_66656b
lea ecx, [edx + 4]
loc_66656b:
cmp eax, edi
fld dword ptr [ecx + 8]
fsub dword ptr [esp + 014h]
fld dword ptr [ecx + 4]
fsub dword ptr [esp + 010h]
fld dword ptr [ecx]
fsub dword ptr [esp + 0Ch]
fstp dword ptr [esp + 024h]
je short loc_66658c
add eax, 030h
jmp short loc_66658f
loc_66658c:
lea eax, [edx + 4]
loc_66658f:
fld dword ptr [eax + 8]
push ebx
fsub dword ptr [esp + 024h]
push ebp
fld dword ptr [eax + 4]
fsub dword ptr [esp + 024h]
fld dword ptr [eax]
fsub dword ptr [esp + 020h]
fld dword ptr [esp + 02Ch]
fmul dword ptr [esp + 02Ch]
fld st(4)
fmul st(0), st(5)
faddp st(1), st(0)
fld st(5)
fmul st(0), st(6)
faddp st(1), st(0)
fld st(1)
fmul st(0), st(2)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld st(4)
fmul st(0), st(5)
faddp st(1), st(0)
fcompp
fstp st(0)
fstp st(0)
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 041h
fstp st(0)
lea eax, [esp + 050h]
jne short loc_6665ea
lea edx, [esp + 014h]
lea ecx, [esp + 044h]
jmp short loc_6665f2
loc_6665ea:
lea edx, [esp + 020h]
lea ecx, [esp + 038h]
loc_6665f2:
push edx
push eax
push ecx
call near ptr _ZmlRK7CMatrixRK7CVector
mov edi, dword ptr [eax]
mov ebx, dword ptr [eax + 4]
mov ebp, dword ptr [eax + 8]
add esp, 0Ch
push 058h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 010h], eax
test eax, eax
mov byte ptr [esp + 0A0h], 2
je short loc_666657
mov edx, dword ptr ds:[unk_86fc30]
mov ecx, dword ptr ds:[unk_86fc28]
push 0
push 0
push edx
mov edx, dword ptr ds:[unk_86fc2c]
push ecx
mov ecx, dword ptr [esi + 0Ch]
push edx
mov edx, dword ptr [ecx + 058Ch]
push 03E8h
push 0C350h
push edx
mov ecx, eax
call near ptr CTask_86FBB4__constructor
mov esi, eax
jmp short loc_666659
loc_666657:
xor esi, esi
loc_666659:
lea eax, [esi + 044h]
mov dword ptr [eax], edi
mov dword ptr [eax + 4], ebx
lea ecx, [esp + 050h]
mov dword ptr [eax + 8], ebp
mov dword ptr [esp + 0A0h], 0FFFFFFFFh
call near ptr _ZN7CMatrixD2Ev
pop ebp
mov eax, esi
pop ebx
loc_66667c:
mov ecx, dword ptr [esp + 090h]
pop edi
pop esi
mov dword ptr fs:[0], ecx
add esp, 094h
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
