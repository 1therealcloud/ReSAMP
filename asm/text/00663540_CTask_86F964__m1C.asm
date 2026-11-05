.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CPed12SetMoveStateE10eMoveState:near
extern _ZN8CGeneral16LimitRadianAngleEf:near
extern _ZN8CGeneral27GetRadianAngleBetweenPointsEffff:near
extern sub_65ef80:near
extern sub_667a10:near
extern sub_667ad0:near
extern sub_667ca0:near
public CTask_86F964__m1C
public loc_663557
public loc_66355a
public loc_6635a0
public loc_6635d1
.text segment byte public use32 'CODE'
CTask_86F964__m1C:
sub esp, 0Ch
push esi
mov esi, dword ptr [esp + 014h]
mov eax, dword ptr [esi + 014h]
test eax, eax
push edi
mov edi, ecx
je short loc_663557
add eax, 030h
jmp short loc_66355a
loc_663557:
lea eax, [esi + 4]
loc_66355a:
fld dword ptr [edi + 0Ch]
mov ecx, edi
fsub dword ptr [eax]
push esi
fstp dword ptr [esp + 0Ch]
fld dword ptr [edi + 010h]
fsub dword ptr [eax + 4]
fstp dword ptr [esp + 010h]
fld dword ptr [edi + 018h]
fld dword ptr [esp + 0Ch]
fmul dword ptr [esp + 0Ch]
fld dword ptr [esp + 010h]
fmul dword ptr [esp + 010h]
faddp st(1), st(0)
fld st(1)
fmul st(0), st(2)
fcompp
fnstsw ax
fstp st(0)
test ah, 1
je short loc_6635a0
call near ptr sub_667a10
test al, al
mov ecx, edi
push esi
je short loc_6635d1
loc_6635a0:
call near ptr sub_667ca0
push 1
mov ecx, esi
call near ptr _ZN4CPed12SetMoveStateE10eMoveState
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 05Ch]
mov ecx, dword ptr [edi + 8]
push ecx
mov ecx, esi
call near ptr _ZN4CPed12SetMoveStateE10eMoveState
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 05Ch]
pop edi
mov al, 1
pop esi
add esp, 0Ch
ret 4
loc_6635d1:
call near ptr sub_65ef80
mov eax, dword ptr [esp + 0Ch]
mov ecx, dword ptr [esp + 8]
push 0
push 0
push eax
push ecx
call near ptr _ZN8CGeneral27GetRadianAngleBetweenPointsEffff
fstp dword ptr [esp + 028h]
mov edx, dword ptr [esp + 028h]
push edx
call near ptr _ZN8CGeneral16LimitRadianAngleEf
add esp, 014h
fstp dword ptr [esi + 055Ch]
push esi
mov ecx, edi
call near ptr sub_667ad0
pop edi
xor al, al
pop esi
add esp, 0Ch
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
