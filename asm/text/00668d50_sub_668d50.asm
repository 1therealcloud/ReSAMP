.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskSimpleMoveAchieveHeading__ctor:near
extern _ZN20CTaskSimpleGoToPointC2EiRK7CVectorfbb:near
extern _ZN21CTaskSimpleStandStillC2Eibbf:near
extern _ZN5CTasknwEj:near
extern _eh_handler_668d50:near
public sub_668d50
public loc_668ddb
public loc_668e19
public loc_668e58
public loc_668e60
public loc_668e62
.text segment byte public use32 'CODE'
sub_668d50:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_668d50
push eax
mov dword ptr fs:[0], esp
push esi
mov esi, ecx
mov ecx, dword ptr [esp + 014h]
xor eax, eax
cmp ecx, 0386h
jg near ptr loc_668e58
je near ptr loc_668e19
cmp ecx, 0CBh
je short loc_668ddb
cmp ecx, 0384h
jne near ptr loc_668e62
push 030h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 014h], eax
test eax, eax
mov dword ptr [esp + 0Ch], 0
je near ptr loc_668e60
mov ecx, dword ptr [esi + 01Ch]
push 0
push 0
push ecx
mov ecx, dword ptr [esi + 0Ch]
lea edx, [esi + 010h]
push edx
push ecx
mov ecx, eax
call near ptr _ZN20CTaskSimpleGoToPointC2EiRK7CVectorfbb
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 4
loc_668ddb:
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 014h], eax
test eax, eax
mov dword ptr [esp + 0Ch], 1
je short loc_668e60
push 041000000h
push 0
push 0
push 0
mov ecx, eax
call near ptr _ZN21CTaskSimpleStandStillC2Eibbf
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 4
loc_668e19:
push 018h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 014h], eax
test eax, eax
mov dword ptr [esp + 0Ch], 2
je short loc_668e60
mov edx, dword ptr [esi + 028h]
mov ecx, dword ptr [esi + 024h]
push edx
mov edx, dword ptr [esi + 020h]
push ecx
push edx
mov ecx, eax
call near ptr CTaskSimpleMoveAchieveHeading__ctor
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 4
loc_668e58:
cmp ecx, 0516h
jne short loc_668e62
loc_668e60:
xor eax, eax
loc_668e62:
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
