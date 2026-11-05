.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN13CEventHandler16IsTemporaryEventERK6CEvent:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
public CTaskComplexGoToPointAndStandStillTimed__m18
public loc_668679
public loc_668696
.text segment byte public use32 'CODE'
CTaskComplexGoToPointAndStandStillTimed__m18:
mov edx, dword ptr [esp + 4]
push ebx
push ebp
mov ebp, dword ptr [esp + 010h]
push esi
push edi
mov edi, dword ptr [esp + 01Ch]
push edi
mov esi, ecx
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
push ebp
push edx
call dword ptr [eax + 018h]
mov bl, al
test bl, bl
je short loc_668696
cmp ebp, 1
jne short loc_668696
test edi, edi
je short loc_668679
push edi
call near ptr _ZN13CEventHandler16IsTemporaryEventERK6CEvent
add esp, 4
test al, al
jne short loc_668696
loc_668679:
mov al, byte ptr [esi + 034h]
test al, al
je short loc_668696
mov edx, dword ptr [esi + 02Ch]
mov ecx, dword ptr [esi + 030h]
mov byte ptr [esi + 035h], 1
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
sub eax, edx
sub ecx, eax
mov dword ptr [esi + 030h], ecx
loc_668696:
pop edi
pop esi
pop ebp
mov al, bl
pop ebx
ret 0Ch
db 090h
.text ends
end
