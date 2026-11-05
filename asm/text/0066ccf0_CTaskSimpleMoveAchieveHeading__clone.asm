.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleC2Ev:near
extern _ZN5CTasknwEj:near
extern __vt__CTaskSimpleMoveAchieveHeading:byte
extern _eh_handler_66ccf0:near
public CTaskSimpleMoveAchieveHeading__clone
public loc_66cd67
.text segment byte public use32 'CODE'
CTaskSimpleMoveAchieveHeading__clone:
push -1
push offset _eh_handler_66ccf0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 010h
push esi
push edi
push 018h
mov edi, ecx
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 014h], esi
xor eax, eax
cmp esi, eax
mov dword ptr [esp + 020h], eax
je short loc_66cd67
mov ecx, dword ptr [edi + 0Ch]
mov eax, dword ptr [edi + 010h]
mov edx, dword ptr [edi + 8]
mov dword ptr [esp + 0Ch], ecx
mov ecx, esi
mov dword ptr [esp + 010h], eax
mov dword ptr [esp + 8], edx
call near ptr _ZN11CTaskSimpleC2Ev
mov al, byte ptr [esi + 014h]
mov ecx, dword ptr [esp + 0Ch]
mov edx, dword ptr [esp + 010h]
and al, 0FEh
mov byte ptr [esi + 014h], al
mov eax, dword ptr [esp + 8]
mov dword ptr [esi + 8], eax
mov dword ptr [esi], offset __vt__CTaskSimpleMoveAchieveHeading
mov dword ptr [esi + 0Ch], ecx
mov dword ptr [esi + 010h], edx
mov eax, esi
loc_66cd67:
mov ecx, dword ptr [esp + 018h]
pop edi
pop esi
mov dword ptr fs:[0], ecx
add esp, 01Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
