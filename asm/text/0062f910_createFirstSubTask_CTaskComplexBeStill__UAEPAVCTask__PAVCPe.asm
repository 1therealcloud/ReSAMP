.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??_7CTaskSimpleStandStill@@6B@:byte
extern _ZN11CTaskSimpleC2Ev:near
extern _ZN19CTaskSimpleCarDriveC2EP8CVehicleP28CTaskUtilityLineUpPedWithCarb:near
extern _ZN5CTasknwEj:near
extern _eh_handler_62f910:near
public ?createFirstSubTask@CTaskComplexBeStill@@UAEPAVCTask@@PAVCPed@@@Z
public loc_62f975
public loc_62f9d2
.text segment byte public use32 'CODE'
?createFirstSubTask@CTaskComplexBeStill@@UAEPAVCTask@@PAVCPed@@@Z:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_62f910
push eax
mov dword ptr fs:[0], esp
push ebx
push esi
mov esi, dword ptr [esp + 018h]
mov eax, dword ptr [esi + 046Ch]
test ah, 1
je short loc_62f975
push 060h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
xor ebx, ebx
cmp eax, ebx
mov dword ptr [esp + 010h], ebx
je near ptr loc_62f9d2
mov ecx, dword ptr [esi + 058Ch]
push ebx
push ebx
push ecx
mov ecx, eax
call near ptr _ZN19CTaskSimpleCarDriveC2EP8CVehicleP28CTaskUtilityLineUpPedWithCarb
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop esi
pop ebx
add esp, 0Ch
ret 4
loc_62f975:
push 020h
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 018h], esi
xor ebx, ebx
cmp esi, ebx
mov dword ptr [esp + 010h], 1
je short loc_62f9d2
mov ecx, esi
call near ptr _ZN11CTaskSimpleC2Ev
mov dword ptr [esi], offset ??_7CTaskSimpleStandStill@@6B@
mov dword ptr [esi + 8], ebx
mov dword ptr [esi + 0Ch], ebx
mov dword ptr [esi + 010h], ebx
mov byte ptr [esi + 014h], bl
mov byte ptr [esi + 015h], bl
mov byte ptr [esi + 018h], 1
mov byte ptr [esi + 019h], bl
mov dword ptr [esi + 01Ch], 041000000h
mov eax, esi
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop esi
pop ebx
add esp, 0Ch
ret 4
loc_62f9d2:
mov ecx, dword ptr [esp + 8]
pop esi
xor eax, eax
mov dword ptr fs:[0], ecx
pop ebx
add esp, 0Ch
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
