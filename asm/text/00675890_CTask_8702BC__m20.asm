.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskSimpleMoveAchieveHeading__ctor:near
extern CTask_8700A8__constructor:near
extern _ZN5CTasknwEj:near
extern _ZN8CGeneral16LimitRadianAngleEf:near
extern _ZN8CGeneral27GetRadianAngleBetweenPointsEffff:near
extern _eh_handler_675890:near
extern unk_863244:byte
extern unk_86fc7c:byte
extern unk_86fc80:byte
extern unk_86fca4:byte
extern unk_86fca8:byte
public CTask_8702BC__m20
public loc_6758d8
public loc_675900
public loc_675903
public loc_6759a1
public loc_675a0f
.text segment byte public use32 'CODE'
CTask_8702BC__m20:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_675890
push eax
mov dword ptr fs:[0], esp
sub esp, 01Ch
push esi
mov esi, ecx
mov eax, dword ptr [esi + 0Ch]
test eax, eax
je near ptr loc_675a0f
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
call dword ptr [eax + 010h]
cmp eax, 038Ah
je short loc_6758d8
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [ecx]
call dword ptr [edx + 010h]
cmp eax, 0384h
jne near ptr loc_675a0f
loc_6758d8:
mov ecx, dword ptr [esi + 0Ch]
mov eax, dword ptr [ecx + 4]
mov edx, dword ptr [ecx + 8]
mov dword ptr [esp + 8], eax
mov eax, dword ptr [ecx + 0Ch]
mov dword ptr [esp + 0Ch], edx
mov edx, dword ptr [esp + 030h]
mov dword ptr [esp + 010h], eax
mov eax, dword ptr [edx + 014h]
test eax, eax
je short loc_675900
add eax, 030h
jmp short loc_675903
loc_675900:
lea eax, [edx + 4]
loc_675903:
fld dword ptr [eax + 4]
fsub dword ptr [esp + 0Ch]
fld dword ptr [eax]
fsub dword ptr [esp + 8]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fstp st(2)
fstp st(0)
fcomp dword ptr ds:[unk_863244]
fnstsw ax
test ah, 041h
jp short loc_6759a1
mov edx, dword ptr [ecx + 014h]
lea eax, [ecx + 010h]
mov ecx, dword ptr [eax]
mov eax, dword ptr [eax + 8]
push 0
push 0
push edx
push ecx
mov dword ptr [esp + 02Ch], eax
call near ptr _ZN8CGeneral27GetRadianAngleBetweenPointsEffff
fstp dword ptr [esp + 040h]
mov ecx, dword ptr [esp + 040h]
push ecx
call near ptr _ZN8CGeneral16LimitRadianAngleEf
fstp dword ptr [esp + 044h]
push 018h
call near ptr _ZN5CTasknwEj
add esp, 018h
mov dword ptr [esp + 4], eax
test eax, eax
mov dword ptr [esp + 028h], 0
je near ptr loc_675a0f
mov edx, dword ptr ds:[unk_86fc80]
mov ecx, dword ptr ds:[unk_86fc7c]
push edx
mov edx, dword ptr [esp + 034h]
push ecx
push edx
mov ecx, eax
call near ptr CTaskSimpleMoveAchieveHeading__ctor
pop esi
mov ecx, dword ptr [esp + 01Ch]
mov dword ptr fs:[0], ecx
add esp, 028h
ret 4
loc_6759a1:
push 060h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 030h], eax
test eax, eax
mov dword ptr [esp + 028h], 1
je short loc_675a0f
mov edx, dword ptr [esi + 0Ch]
mov ecx, dword ptr [edx + 4]
add edx, 4
push 1
mov dword ptr [esp + 0Ch], ecx
mov ecx, dword ptr [edx + 4]
push -1
mov dword ptr [esp + 014h], ecx
mov edx, dword ptr [edx + 8]
mov ecx, dword ptr ds:[unk_86fca8]
push 0
push ecx
mov dword ptr [esp + 020h], edx
mov edx, dword ptr ds:[unk_86fca4]
push edx
push 03E4CCCCDh
lea ecx, [esp + 020h]
push ecx
push 4
mov ecx, eax
call near ptr CTask_8700A8__constructor
pop esi
mov ecx, dword ptr [esp + 01Ch]
mov dword ptr fs:[0], ecx
add esp, 028h
ret 4
loc_675a0f:
mov ecx, dword ptr [esp + 020h]
xor eax, eax
pop esi
mov dword ptr fs:[0], ecx
add esp, 028h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
