.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplexMoveGoToPointAndStandStill__ctor:near
extern _ZN5CTasknwEj:near
extern __vt__CTaskComplexGoToPointAndStandStillTimed:byte
extern _eh_handler_66cf30:near
public CTaskComplexGoToPointAndStandStillTimed__clone
public loc_66cfb4
.text segment byte public use32 'CODE'
CTaskComplexGoToPointAndStandStillTimed__clone:
push -1
push offset _eh_handler_66cf30
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push ebx
push esi
push edi
push 038h
mov edi, ecx
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 0Ch], esi
xor ebx, ebx
cmp esi, ebx
mov dword ptr [esp + 018h], ebx
je short loc_66cfb4
fld dword ptr [edi + 020h]
mov ecx, dword ptr [edi + 0Ch]
push ebp
mov ebp, dword ptr [edi + 028h]
push ebx
push ebx
sub esp, 8
fstp dword ptr [esp + 4]
fld dword ptr [edi + 01Ch]
lea eax, [edi + 010h]
fstp dword ptr [esp]
push eax
push ecx
mov ecx, esi
call near ptr CTaskComplexMoveGoToPointAndStandStill__ctor
mov dword ptr [esi + 028h], ebp
mov dword ptr [esi], offset __vt__CTaskComplexGoToPointAndStandStillTimed
pop ebp
pop edi
mov dword ptr [esi + 02Ch], ebx
mov dword ptr [esi + 030h], ebx
mov byte ptr [esi + 034h], bl
mov byte ptr [esi + 035h], bl
mov eax, esi
pop esi
pop ebx
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_66cfb4:
mov ecx, dword ptr [esp + 010h]
pop edi
pop esi
xor eax, eax
pop ebx
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
