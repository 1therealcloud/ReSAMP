.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0CTaskSimpleGunCtrl@@QAE@PAVCEntity@@PAURwV3D@@PAU3@EGH@Z:near
extern ??0CTaskSimplePause@@QAE@H@Z:near
extern CTaskSimpleMoveAchieveHeading__ctor:near
extern _ZN20CTaskComplexLeaveCarC2EP8CVehicleiibb:near
extern _ZN5CTasknwEj:near
extern _ZN8CGeneral16LimitRadianAngleEf:near
extern _ZN8CGeneral27GetRadianAngleBetweenPointsEffff:near
extern _eh_handler_6973b0:near
extern random:near
extern unk_86fc7c:byte
extern unk_86fc80:byte
public sub_6973b0
public loc_697441
public loc_697470
public loc_6974a8
public loc_6974ba
public loc_6974c9
public loc_6974cc
public loc_697550
public loc_697560
public loc_697562
public loc_697574
.text segment byte public use32 'CODE'
sub_6973b0:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_6973b0
push eax
mov dword ptr fs:[0], esp
sub esp, 0Ch
push esi
mov esi, ecx
mov ecx, dword ptr [esp + 020h]
xor eax, eax
cmp ecx, 0386h
jg near ptr loc_697550
je near ptr loc_6974a8
cmp ecx, 0CAh
je short loc_697441
cmp ecx, 02C0h
jne near ptr loc_697562
push 034h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 020h], eax
test eax, eax
mov dword ptr [esp + 018h], 1
je near ptr loc_697560
mov ecx, dword ptr [esp + 024h]
mov edx, dword ptr [ecx + 058Ch]
push 0
push 1
push 0
push 0
push edx
mov ecx, eax
call near ptr _ZN20CTaskComplexLeaveCarC2EP8CVehicleiibb
pop esi
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr fs:[0], ecx
add esp, 018h
ret 8
loc_697441:
mov eax, dword ptr [esp + 024h]
mov ecx, dword ptr [eax + 058Ch]
xor esi, esi
test ecx, ecx
je short loc_697470
mov ecx, dword ptr [eax + 046Ch]
test ch, 1
je short loc_697470
push 07D0h
push 03E8h
call near ptr random
add esp, 8
mov esi, eax
loc_697470:
push 018h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 024h], eax
test eax, eax
mov dword ptr [esp + 018h], 0
je near ptr loc_697560
push esi
mov ecx, eax
call near ptr ??0CTaskSimplePause@@QAE@H@Z
pop esi
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr fs:[0], ecx
add esp, 018h
ret 8
loc_6974a8:
push edi
mov edi, dword ptr [esp + 028h]
mov eax, dword ptr [edi + 014h]
test eax, eax
lea edx, [eax + 030h]
jne short loc_6974ba
lea edx, [edi + 4]
loc_6974ba:
mov eax, dword ptr [esi + 010h]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_6974c9
lea eax, [ecx + 030h]
jmp short loc_6974cc
loc_6974c9:
add eax, 4
loc_6974cc:
fld dword ptr [eax]
push 0
fsub dword ptr [edx]
push 0
fstp dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 010h]
fld dword ptr [eax + 4]
fsub dword ptr [edx + 4]
fstp dword ptr [esp + 014h]
mov eax, dword ptr [esp + 014h]
push eax
push ecx
call near ptr _ZN8CGeneral27GetRadianAngleBetweenPointsEffff
fstp dword ptr [esp + 038h]
mov edx, dword ptr [esp + 038h]
push edx
call near ptr _ZN8CGeneral16LimitRadianAngleEf
fst dword ptr [esp + 03Ch]
push 018h
fstp dword ptr [edi + 055Ch]
call near ptr _ZN5CTasknwEj
add esp, 018h
mov dword ptr [esp + 024h], eax
test eax, eax
mov dword ptr [esp + 01Ch], 2
pop edi
je short loc_697560
mov ecx, dword ptr ds:[unk_86fc80]
mov edx, dword ptr ds:[unk_86fc7c]
push ecx
mov ecx, dword ptr [esp + 028h]
push edx
push ecx
mov ecx, eax
call near ptr CTaskSimpleMoveAchieveHeading__ctor
pop esi
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr fs:[0], ecx
add esp, 018h
ret 8
loc_697550:
cmp ecx, 03FCh
je short loc_697574
cmp ecx, 0516h
jne short loc_697562
loc_697560:
xor eax, eax
loc_697562:
pop esi
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr fs:[0], ecx
add esp, 018h
ret 8
loc_697574:
push 03Ch
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 024h], eax
test eax, eax
mov dword ptr [esp + 018h], 3
je short loc_697560
mov edx, dword ptr [esi + 010h]
push 07D0h
push 064h
push 1
push 0
push 0
push edx
mov ecx, eax
call near ptr ??0CTaskSimpleGunCtrl@@QAE@PAVCEntity@@PAURwV3D@@PAU3@EGH@Z
mov ecx, dword ptr [esp + 010h]
pop esi
mov dword ptr fs:[0], ecx
add esp, 018h
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
