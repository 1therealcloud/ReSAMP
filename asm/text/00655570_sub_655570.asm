.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskSimpleMoveAchieveHeading__ctor:near
extern _ZN18CTaskSimpleRunAnimC2E12AssocGroupId11AnimationIdfiPKcb:near
extern _ZN5CTasknwEj:near
extern _ZN8CGeneral27GetRadianAngleBetweenPointsEffff:near
extern __vt__CTaskSimpleCower:byte
extern _eh_handler_655570:near
extern aCower:byte
extern unk_86fc80:byte
public sub_655570
public loc_6555ab
public loc_6555ad
public loc_6555bf
public loc_65562a
public loc_65563f
.text segment byte public use32 'CODE'
sub_655570:
push -1
push offset _eh_handler_655570
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov ecx, dword ptr [esp + 018h]
xor eax, eax
cmp ecx, 019Ch
je near ptr loc_65563f
cmp ecx, 0386h
je short loc_6555bf
cmp ecx, 0516h
jne short loc_6555ad
loc_6555ab:
xor eax, eax
loc_6555ad:
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
loc_6555bf:
push edi
push 018h
call near ptr _ZN5CTasknwEj
mov edi, eax
add esp, 4
mov dword ptr [esp + 8], edi
test edi, edi
mov dword ptr [esp + 014h], 0
je short loc_65562a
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
loc_65562a:
pop edi
xor eax, eax
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
loc_65563f:
push 020h
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 018h], esi
test esi, esi
mov dword ptr [esp + 010h], 1
je near ptr loc_6555ab
push 0
push offset aCower
push 019Ch
push 040800000h
push 08Fh
push 0
mov ecx, esi
call near ptr _ZN18CTaskSimpleRunAnimC2E12AssocGroupId11AnimationIdfiPKcb
mov ecx, dword ptr [esp + 8]
mov dword ptr [esi], offset __vt__CTaskSimpleCower
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
