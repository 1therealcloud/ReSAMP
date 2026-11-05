.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN24CTaskComplexDriveToPointC2EP8CVehicleRK7CVectorfiifi:near
extern _ZN5CTasknwEj:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _eh_handler_6960b0:near
public CTask_870CF0__m24
public loc_696145
.text segment byte public use32 'CODE'
CTask_870CF0__m24:
push -1
push offset _eh_handler_6960b0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 010h
push esi
mov esi, ecx
mov eax, dword ptr [esi + 024h]
lea edx, [esp + 8]
push edx
mov edx, dword ptr [esi + 0Ch]
push edx
mov edx, dword ptr [esp + 02Ch]
lea ecx, [esi + 024h]
push edx
call dword ptr [eax]
mov eax, dword ptr [esi + 014h]
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esp + 024h], eax
mov eax, dword ptr [esi + 010h]
push 03Ch
mov dword ptr [esi + 018h], ecx
mov dword ptr [esi + 01Ch], eax
mov byte ptr [esi + 020h], 1
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 4], eax
test eax, eax
mov dword ptr [esp + 01Ch], 0
pop esi
je short loc_696145
mov edx, dword ptr [esp + 020h]
push 0
push edx
push -1
push 0
push 041F00000h
lea ecx, [esp + 018h]
push ecx
push 0
mov ecx, eax
call near ptr _ZN24CTaskComplexDriveToPointC2EP8CVehicleRK7CVectorfiifi
mov ecx, dword ptr [esp + 010h]
mov dword ptr fs:[0], ecx
add esp, 01Ch
ret 4
loc_696145:
mov ecx, dword ptr [esp + 010h]
xor eax, eax
mov dword ptr fs:[0], ecx
add esp, 01Ch
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
