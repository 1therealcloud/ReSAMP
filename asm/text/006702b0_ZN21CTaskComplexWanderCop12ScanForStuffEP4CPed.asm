.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN21CTaskComplexWanderCop16LookForCarAlarmsEP4CPed:near
extern _ZN21CTaskComplexWanderCop16LookForCriminalsEP4CPed:near
extern _ZN21CTaskComplexWanderCop20LookForStolenCopCarsEP4CPed:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
public _ZN21CTaskComplexWanderCop12ScanForStuffEP4CPed
public loc_6702cf
public loc_6702f8
public loc_670338
public loc_67034b
.text segment byte public use32 'CODE'
_ZN21CTaskComplexWanderCop12ScanForStuffEP4CPed:
push esi
mov esi, ecx
mov al, byte ptr [esi + 034h]
test al, al
push edi
mov edi, 032h
jne short loc_6702cf
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 02Ch], eax
mov dword ptr [esi + 030h], edi
mov byte ptr [esi + 034h], 1
loc_6702cf:
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [ecx]
call dword ptr [edx + 010h]
cmp eax, 044Fh
je short loc_67034b
mov al, byte ptr [esi + 034h]
test al, al
je short loc_67034b
mov al, byte ptr [esi + 035h]
test al, al
je short loc_6702f8
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 02Ch], eax
mov byte ptr [esi + 035h], 0
loc_6702f8:
mov ecx, dword ptr [esi + 02Ch]
mov edx, dword ptr [esi + 030h]
add edx, ecx
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
cmp ecx, edx
sbb al, al
inc al
test al, al
je short loc_67034b
mov dword ptr [esi + 030h], edi
mov edi, dword ptr [esp + 0Ch]
mov dword ptr [esi + 02Ch], ecx
mov byte ptr [esi + 034h], 1
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
cmp eax, dword ptr [esi + 03Ch]
jb short loc_670338
push edi
mov ecx, esi
call near ptr _ZN21CTaskComplexWanderCop16LookForCarAlarmsEP4CPed
push edi
mov ecx, esi
call near ptr _ZN21CTaskComplexWanderCop20LookForStolenCopCarsEP4CPed
loc_670338:
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
cmp ecx, dword ptr [esi + 038h]
jb short loc_67034b
push edi
mov ecx, esi
call near ptr _ZN21CTaskComplexWanderCop16LookForCriminalsEP4CPed
loc_67034b:
pop edi
pop esi
ret 4
.text ends
end
