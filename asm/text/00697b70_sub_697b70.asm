.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0CTaskSimpleCower@@QAE@XZ:near
extern ??0CTaskSimpleHandsUp@@QAE@H@Z:near
extern ??0CTaskSimplePause@@QAE@H@Z:near
extern CTaskComplexSmartFleeEntity__ctor:near
extern CTaskSimpleMoveAchieveHeading__ctor:near
extern CTask_wander__constructor:near
extern _ZN20CTaskComplexLeaveCarC2EP8CVehicleiibb:near
extern _ZN5CTasknwEj:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN8CGeneral16LimitRadianAngleEf:near
extern _ZN8CGeneral24GetNodeHeadingFromVectorEff:near
extern _ZN8CGeneral27GetRadianAngleBetweenPointsEffff:near
extern _eh_handler_697b70:near
extern random:near
extern unk_86f674:byte
extern unk_86f678:byte
extern unk_86fc7c:byte
extern unk_86fc80:byte
extern unk_c18cec:byte
extern unk_c18cf0:byte
public sub_697b70
public loc_697c02
public loc_697c31
public loc_697c6a
public loc_697cb7
public loc_697d0e
public loc_697d1f
public loc_697d2e
public loc_697d31
public loc_697db5
public loc_697dcc
public loc_697dce
public loc_697de1
public loc_697df4
public loc_697e04
public loc_697e0d
public loc_697e10
public loc_697e1c
public loc_697e1f
public loc_697e6a
public loc_697e6c
public loc_697e93
.text segment byte public use32 'CODE'
sub_697b70:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_697b70
push eax
mov dword ptr fs:[0], esp
sub esp, 0Ch
push esi
push edi
mov edi, ecx
mov ecx, dword ptr [esp + 024h]
xor eax, eax
cmp ecx, 0386h
jg near ptr loc_697db5
je near ptr loc_697d0e
cmp ecx, 019Dh
jg near ptr loc_697cb7
je near ptr loc_697c6a
cmp ecx, 0CAh
je short loc_697c02
cmp ecx, 019Ch
jne near ptr loc_697dce
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 028h], eax
test eax, eax
mov dword ptr [esp + 01Ch], 3
je near ptr loc_697dcc
mov ecx, eax
call near ptr ??0CTaskSimpleCower@@QAE@XZ
pop edi
pop esi
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr fs:[0], ecx
add esp, 018h
ret 8
loc_697c02:
mov eax, dword ptr [esp + 028h]
mov ecx, dword ptr [eax + 058Ch]
xor esi, esi
test ecx, ecx
je short loc_697c31
mov ecx, dword ptr [eax + 046Ch]
test ch, 1
je short loc_697c31
push 07D0h
push 03E8h
call near ptr random
add esp, 8
mov esi, eax
loc_697c31:
push 018h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 028h], eax
test eax, eax
mov dword ptr [esp + 01Ch], 0
je near ptr loc_697dcc
push esi
mov ecx, eax
call near ptr ??0CTaskSimplePause@@QAE@H@Z
pop edi
pop esi
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr fs:[0], ecx
add esp, 018h
ret 8
loc_697c6a:
push 034h
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 028h], esi
test esi, esi
mov dword ptr [esp + 01Ch], 5
je near ptr loc_697dcc
push 01388h
push 0BB8h
call near ptr random
add esp, 8
push eax
mov ecx, esi
call near ptr ??0CTaskSimpleHandsUp@@QAE@H@Z
pop edi
pop esi
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr fs:[0], ecx
add esp, 018h
ret 8
loc_697cb7:
cmp ecx, 02C0h
jne near ptr loc_697dce
push 034h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 024h], eax
test eax, eax
mov dword ptr [esp + 01Ch], 1
je near ptr loc_697dcc
mov ecx, dword ptr [esp + 028h]
mov edx, dword ptr [ecx + 058Ch]
push 0
push 1
push 0
push 0
push edx
mov ecx, eax
call near ptr _ZN20CTaskComplexLeaveCarC2EP8CVehicleiibb
pop edi
pop esi
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr fs:[0], ecx
add esp, 018h
ret 8
loc_697d0e:
mov esi, dword ptr [esp + 028h]
mov eax, dword ptr [esi + 014h]
test eax, eax
lea edx, [eax + 030h]
jne short loc_697d1f
lea edx, [esi + 4]
loc_697d1f:
mov eax, dword ptr [edi + 0Ch]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_697d2e
lea eax, [ecx + 030h]
jmp short loc_697d31
loc_697d2e:
add eax, 4
loc_697d31:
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
fstp dword ptr [esi + 055Ch]
call near ptr _ZN5CTasknwEj
add esp, 018h
mov dword ptr [esp + 024h], eax
test eax, eax
mov dword ptr [esp + 01Ch], 2
je short loc_697dcc
mov ecx, dword ptr ds:[unk_86fc80]
mov edx, dword ptr ds:[unk_86fc7c]
push ecx
mov ecx, dword ptr [esp + 02Ch]
push edx
push ecx
mov ecx, eax
call near ptr CTaskSimpleMoveAchieveHeading__ctor
pop edi
pop esi
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr fs:[0], ecx
add esp, 018h
ret 8
loc_697db5:
sub ecx, 038Fh
je near ptr loc_697e93
dec ecx
je short loc_697de1
sub ecx, 0186h
jne short loc_697dce
loc_697dcc:
xor eax, eax
loc_697dce:
pop edi
pop esi
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr fs:[0], ecx
add esp, 018h
ret 8
loc_697de1:
push ebx
mov ebx, dword ptr [esp + 02Ch]
mov edx, dword ptr [ebx + 014h]
test edx, edx
push ebp
lea ebp, [edx + 030h]
jne short loc_697df4
lea ebp, [ebx + 4]
loc_697df4:
mov eax, dword ptr [edi + 0Ch]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
lea esi, [ecx + 030h]
jne short loc_697e04
lea esi, [eax + 4]
loc_697e04:
test edx, edx
je short loc_697e0d
add edx, 030h
jmp short loc_697e10
loc_697e0d:
lea edx, [ebx + 4]
loc_697e10:
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_697e1c
lea eax, [ecx + 030h]
jmp short loc_697e1f
loc_697e1c:
add eax, 4
loc_697e1f:
fld dword ptr [ebp + 4]
sub esp, 8
fsub dword ptr [esi + 4]
fstp dword ptr [esp + 4]
fld dword ptr [edx]
fsub dword ptr [eax]
fstp dword ptr [esp]
call near ptr _ZN8CGeneral24GetNodeHeadingFromVectorEff
push 038h
mov byte ptr [esp + 03Ch], al
call near ptr _ZN5CTasknwEj
add esp, 0Ch
mov dword ptr [esp + 02Ch], eax
test eax, eax
pop ebp
mov dword ptr [esp + 020h], 6
pop ebx
je short loc_697e6a
mov edx, dword ptr [esp + 028h]
push 1
push edx
push 4
mov ecx, eax
call near ptr CTask_wander__constructor
jmp short loc_697e6c
loc_697e6a:
xor eax, eax
loc_697e6c:
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [edi + 010h], ecx
mov dword ptr [edi + 014h], 02710h
mov byte ptr [edi + 018h], 1
pop edi
pop esi
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr fs:[0], ecx
add esp, 018h
ret 8
loc_697e93:
push 040h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 028h], eax
test eax, eax
mov dword ptr [esp + 01Ch], 4
je near ptr loc_697dcc
mov edx, dword ptr ds:[unk_c18cf0]
mov ecx, dword ptr ds:[unk_86f678]
push edx
mov edx, dword ptr ds:[unk_86f674]
push ecx
mov ecx, dword ptr ds:[unk_c18cec]
push edx
mov edx, dword ptr [edi + 0Ch]
push ecx
push 0
push edx
mov ecx, eax
call near ptr CTaskComplexSmartFleeEntity__ctor
mov ecx, dword ptr [esp + 014h]
pop edi
pop esi
mov dword ptr fs:[0], ecx
add esp, 018h
ret 8
db 090h,090h,090h
.text ends
end
