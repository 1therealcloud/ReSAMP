.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleC2Ev:near
extern _ZN5CTasknwEj:near
extern _ZNK35CTaskComplexTurnToFaceEntityOrCoord20ComputeTargetHeadingEP4CPed:near
extern __vt__CTaskSimpleMoveAchieveHeading:byte
extern _eh_handler_670850:near
public _ZN35CTaskComplexTurnToFaceEntityOrCoord18CreateFirstSubTaskEP4CPed
public loc_67088d
public loc_670907
.text segment byte public use32 'CODE'
_ZN35CTaskComplexTurnToFaceEntityOrCoord18CreateFirstSubTaskEP4CPed:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_670850
push eax
mov dword ptr fs:[0], esp
sub esp, 0Ch
push edi
mov edi, ecx
mov al, byte ptr [edi + 010h]
test al, al
je short loc_67088d
mov eax, dword ptr [edi + 0Ch]
test eax, eax
jne short loc_67088d
xor eax, eax
pop edi
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr fs:[0], ecx
add esp, 018h
ret 4
loc_67088d:
mov eax, dword ptr [esp + 020h]
push esi
push eax
mov ecx, edi
call near ptr _ZNK35CTaskComplexTurnToFaceEntityOrCoord20ComputeTargetHeadingEP4CPed
fstp dword ptr [esp + 024h]
push 018h
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 010h], esi
test esi, esi
mov dword ptr [esp + 01Ch], 0
je short loc_670907
mov ecx, dword ptr [edi + 024h]
mov edx, dword ptr [edi + 020h]
mov dword ptr [esp + 0Ch], ecx
mov ecx, esi
mov dword ptr [esp + 8], edx
call near ptr _ZN11CTaskSimpleC2Ev
mov al, byte ptr [esi + 014h]
mov ecx, dword ptr [esp + 8]
mov edx, dword ptr [esp + 0Ch]
and al, 0FEh
mov byte ptr [esi + 014h], al
mov eax, dword ptr [esp + 024h]
mov dword ptr [esi + 8], eax
mov dword ptr [esi], offset __vt__CTaskSimpleMoveAchieveHeading
mov dword ptr [esi + 0Ch], ecx
mov dword ptr [esi + 010h], edx
mov eax, esi
pop esi
pop edi
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr fs:[0], ecx
add esp, 018h
ret 4
loc_670907:
mov ecx, dword ptr [esp + 014h]
pop esi
xor eax, eax
pop edi
mov dword ptr fs:[0], ecx
add esp, 018h
ret 4
db 090h,090h,090h,090h
.text ends
end
