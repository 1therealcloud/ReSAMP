.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskSimpleMoveAchieveHeading__ctor:near
extern CTask_86F1F4__constructor:near
extern _ZN5CTasknwEj:near
extern _ZN8CGeneral27GetRadianAngleBetweenPointsEffff:near
extern _eh_handler_6533e0:near
extern unk_86fc80:byte
public sub_6533e0
public loc_65341b
public loc_65341d
public loc_65342f
public loc_65349a
public loc_6534af
.text segment byte public use32 'CODE'
sub_6533e0:
push -1
push offset _eh_handler_6533e0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov ecx, dword ptr [esp + 018h]
xor eax, eax
cmp ecx, 01F5h
je near ptr loc_6534af
cmp ecx, 0386h
je short loc_65342f
cmp ecx, 0516h
jne short loc_65341d
loc_65341b:
xor eax, eax
loc_65341d:
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
loc_65342f:
push edi
push 018h
call near ptr _ZN5CTasknwEj
mov edi, eax
add esp, 4
mov dword ptr [esp + 8], edi
test edi, edi
mov dword ptr [esp + 014h], 0
je short loc_65349a
fld dword ptr [esi + 010h]
push 0
fchs
push 0
sub esp, 8
fstp dword ptr [esp + 4]
fld dword ptr [esi + 0Ch]
fchs
fstp dword ptr [esp]
call near ptr _ZN8CGeneral27GetRadianAngleBetweenPointsEffff
mov eax, dword ptr ds:[unk_86fc80]
fstp dword ptr [esp + 02Ch]
mov ecx, dword ptr [esp + 02Ch]
add esp, 010h
push eax
push 040000000h
push ecx
mov ecx, edi
call near ptr CTaskSimpleMoveAchieveHeading__ctor
pop edi
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
loc_65349a:
pop edi
xor eax, eax
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
loc_6534af:
push 014h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 010h], 1
je near ptr loc_65341b
mov edx, dword ptr [esi + 018h]
push edx
mov ecx, eax
call near ptr CTask_86F1F4__constructor
mov ecx, dword ptr [esp + 8]
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
