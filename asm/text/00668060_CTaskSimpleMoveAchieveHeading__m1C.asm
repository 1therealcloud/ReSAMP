.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN16IKChainManager_c11AbortLookAtEP4CPedi:near
extern _ZN16IKChainManager_c9IsLookingEP4CPed:near
extern _ZN4CPed12SetMoveStateE10eMoveState:near
extern _ZN4CPed18RestoreHeadingRateEv:near
extern _ZN8CGeneral16LimitRadianAngleEf:near
extern g_ikChainMan:byte
extern sub_667f20:near
public CTaskSimpleMoveAchieveHeading__m1C
public loc_668101
public loc_668108
.text segment byte public use32 'CODE'
CTaskSimpleMoveAchieveHeading__m1C:
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi + 046Ch]
test ah, 1
push edi
mov edi, ecx
jne near ptr loc_668101
mov ecx, esi
call near ptr _ZN4CPed18RestoreHeadingRateEv
fld dword ptr [edi + 0Ch]
fmul dword ptr [esi + 0560h]
push 1
mov ecx, esi
fstp dword ptr [esi + 0560h]
call near ptr _ZN4CPed12SetMoveStateE10eMoveState
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 05Ch]
mov ecx, dword ptr [edi + 8]
mov dword ptr [esi + 055Ch], ecx
fld dword ptr [edi + 8]
fsub dword ptr [esi + 0558h]
push ecx
fabs
fstp dword ptr [esp]
call near ptr _ZN8CGeneral16LimitRadianAngleEf
fabs
fcomp dword ptr [edi + 010h]
add esp, 4
fnstsw ax
test ah, 5
jp short loc_668108
mov edx, dword ptr [esi + 0558h]
mov ecx, esi
mov dword ptr [esi + 055Ch], edx
call near ptr _ZN4CPed18RestoreHeadingRateEv
test byte ptr [edi + 014h], 1
je short loc_668101
push esi
mov ecx, offset g_ikChainMan
call near ptr _ZN16IKChainManager_c9IsLookingEP4CPed
test al, al
je short loc_668101
push 0FAh
push esi
mov ecx, offset g_ikChainMan
call near ptr _ZN16IKChainManager_c11AbortLookAtEP4CPedi
loc_668101:
pop edi
mov al, 1
pop esi
ret 4
loc_668108:
push esi
mov ecx, edi
call near ptr sub_667f20
pop edi
xor al, al
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
