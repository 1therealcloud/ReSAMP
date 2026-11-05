.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplexTrackEntity__ctor:near
extern _ZN5CTasknwEj:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _eh_handler_65f4e0:near
public CTaskComplexTrackEntity__clone
public loc_65f517
public loc_65f51b
public loc_65f51e
public loc_65f572
public loc_65f574
.text segment byte public use32 'CODE'
CTaskComplexTrackEntity__clone:
push -1
push offset _eh_handler_65f4e0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov al, byte ptr [esi + 038h]
test al, al
push edi
je short loc_65f51b
test al, al
je short loc_65f517
mov edi, dword ptr [esi + 034h]
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov eax, dword ptr [esi + 030h]
sub edi, ecx
add edi, eax
jmp short loc_65f51e
loc_65f517:
xor edi, edi
jmp short loc_65f51e
loc_65f51b:
mov edi, dword ptr [esi + 020h]
loc_65f51e:
push 058h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 8], eax
test eax, eax
mov dword ptr [esp + 014h], 0
je short loc_65f572
mov edx, dword ptr [esi + 028h]
xor ecx, ecx
mov cl, byte ptr [esi + 02Ch]
push ecx
mov ecx, dword ptr [esi + 024h]
push edx
xor edx, edx
mov dl, byte ptr [esi + 01Ch]
push ecx
push edi
lea ecx, [esi + 010h]
mov edi, dword ptr [ecx]
push edx
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], edi
mov edi, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [edx + 4], edi
mov dword ptr [edx + 8], ecx
mov edx, dword ptr [esi + 0Ch]
push edx
mov ecx, eax
call near ptr CTaskComplexTrackEntity__ctor
jmp short loc_65f574
loc_65f572:
xor eax, eax
loc_65f574:
mov ecx, dword ptr [esi + 03Ch]
mov dword ptr [eax + 03Ch], ecx
mov ecx, dword ptr [esp + 0Ch]
pop edi
mov dword ptr fs:[0], ecx
pop esi
add esp, 010h
ret
db 090h,090h,090h,090h,090h
.text ends
end
