.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskSimpleMoveAchieveHeading__ctor:near
extern CTask_86FAF4__constructor:near
extern _ZN21CTaskSimpleStandStillC2Eibbf:near
extern _ZN5CTasknwEj:near
extern _ZN8CGeneral16LimitRadianAngleEf:near
extern _ZN8CGeneral27GetRadianAngleBetweenPointsEffff:near
extern _eh_handler_664590:near
extern sub_660f60:near
extern unk_86fc7c:byte
extern unk_86fc80:byte
public CTask_86FAC8__m20
public loc_6645c7
public loc_6645db
public loc_66463a
public loc_66469b
public loc_6646d9
public loc_664721
.text segment byte public use32 'CODE'
CTask_86FAC8__m20:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_664590
push eax
mov dword ptr fs:[0], esp
sub esp, 0Ch
push esi
mov esi, ecx
mov eax, dword ptr [esi + 0Ch]
test eax, eax
mov ecx, dword ptr [esi + 8]
jne short loc_6645db
test ecx, ecx
je short loc_6645c7
mov edx, dword ptr [esp + 020h]
mov eax, dword ptr [ecx]
push 0
push 2
push edx
call dword ptr [eax + 018h]
loc_6645c7:
xor eax, eax
pop esi
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr fs:[0], ecx
add esp, 018h
ret 4
loc_6645db:
mov eax, dword ptr [ecx]
call dword ptr [eax + 010h]
cmp eax, 0387h
jne near ptr loc_66469b
mov ecx, dword ptr [esi + 0Ch]
mov eax, dword ptr [ecx + 014h]
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 0Ch], eax
mov al, byte ptr [esi + 015h]
test al, al
mov dword ptr [esp + 4], ecx
mov dword ptr [esp + 8], edx
jne short loc_66463a
fld dword ptr [esp + 0Ch]
fchs
fld dword ptr [esp + 8]
fchs
fld dword ptr [esp + 4]
fchs
fstp dword ptr [esp + 4]
mov ecx, dword ptr [esp + 4]
fstp dword ptr [esp + 8]
mov edx, dword ptr [esp + 8]
fstp dword ptr [esp + 0Ch]
mov eax, dword ptr [esp + 0Ch]
mov dword ptr [esp + 0Ch], eax
loc_66463a:
push 0
push 0
push edx
push ecx
call near ptr _ZN8CGeneral27GetRadianAngleBetweenPointsEffff
fstp dword ptr [esp + 030h]
mov esi, dword ptr [esp + 030h]
push esi
call near ptr _ZN8CGeneral16LimitRadianAngleEf
fstp st(0)
push 018h
call near ptr _ZN5CTasknwEj
add esp, 018h
mov dword ptr [esp + 020h], eax
test eax, eax
mov dword ptr [esp + 018h], 0
je near ptr loc_6645c7
mov ecx, dword ptr ds:[unk_86fc80]
mov edx, dword ptr ds:[unk_86fc7c]
push ecx
push edx
push esi
mov ecx, eax
call near ptr CTaskSimpleMoveAchieveHeading__ctor
pop esi
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr fs:[0], ecx
add esp, 018h
ret 4
loc_66469b:
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
call dword ptr [eax + 010h]
cmp eax, 0386h
je short loc_6646d9
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [ecx]
call dword ptr [edx + 010h]
cmp eax, 0CBh
je short loc_6646d9
mov eax, dword ptr [esp + 020h]
push eax
mov ecx, esi
call near ptr sub_660f60
xor eax, eax
pop esi
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr fs:[0], ecx
add esp, 018h
ret 4
loc_6646d9:
mov al, byte ptr [esi + 014h]
test al, al
je short loc_664721
push 02Ch
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 020h], eax
test eax, eax
mov dword ptr [esp + 018h], 1
je near ptr loc_6645c7
mov ecx, dword ptr [esi + 010h]
mov edx, dword ptr [esi + 0Ch]
push 0
push ecx
push edx
mov ecx, eax
call near ptr CTask_86FAF4__constructor
pop esi
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr fs:[0], ecx
add esp, 018h
ret 4
loc_664721:
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 020h], eax
test eax, eax
mov dword ptr [esp + 018h], 2
je near ptr loc_6645c7
push 041000000h
push 0
push 0
push 01F4h
mov ecx, eax
call near ptr _ZN21CTaskSimpleStandStillC2Eibbf
mov ecx, dword ptr [esp + 010h]
pop esi
mov dword ptr fs:[0], ecx
add esp, 018h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
