.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPlaceable__SetPositionVector:near
extern CTaskComplexMoveGoToPointAndStandStill__m28:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern sub_616920:near
public CTaskComplexGoToPointAndStandStillTimed__m28
public loc_66dd02
public loc_66dd40
public loc_66dd41
.text segment byte public use32 'CODE'
CTaskComplexGoToPointAndStandStillTimed__m28:
push ebx
mov ebx, dword ptr [esp + 8]
push esi
mov esi, ecx
mov al, byte ptr [esi + 034h]
test al, al
je short loc_66dd41
mov al, byte ptr [esi + 035h]
test al, al
je short loc_66dd02
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 02Ch], eax
mov byte ptr [esi + 035h], 0
loc_66dd02:
mov eax, dword ptr [esi + 02Ch]
mov ecx, dword ptr [esi + 030h]
add ecx, eax
push edi
cmp dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE], ecx
sbb al, al
inc al
test al, al
je short loc_66dd40
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [ecx]
call dword ptr [edx + 010h]
cmp eax, 0CBh
je short loc_66dd40
lea edi, [esi + 010h]
push edi
call near ptr sub_616920
add esp, 4
test al, al
je short loc_66dd40
push edi
mov ecx, ebx
call near ptr CPlaceable__SetPositionVector
loc_66dd40:
pop edi
loc_66dd41:
push ebx
mov ecx, esi
call near ptr CTaskComplexMoveGoToPointAndStandStill__m28
pop esi
pop ebx
ret 4
db 090h,090h
.text ends
end
