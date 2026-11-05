.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CCarEnterExit__ComputeTargetDoorToExit:near
extern CEventPedEnteredMyVehicle__ctor:near
extern CEventPedEnteredMyVehicle__dtor:near
extern _ZN11CEventGroup3AddER6CEventb:near
extern _eh_handler_64f540:near
public sub_64f540
public loc_64f572
public loc_64f5d3
public loc_64f5e4
.text segment byte public use32 'CODE'
sub_64f540:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_64f540
push eax
mov dword ptr fs:[0], esp
sub esp, 020h
push ebx
push edi
mov edi, dword ptr [esp + 038h]
mov al, byte ptr [edi + 0488h]
xor ebx, ebx
test al, al
jbe short loc_64f5e4
push ebp
push esi
lea ebp, [edi + 0464h]
loc_64f572:
mov esi, dword ptr [ebp]
test esi, esi
je short loc_64f5d3
cmp esi, dword ptr [esp + 044h]
je short loc_64f5d3
test dword ptr [esi + 0470h], 0800000h
jne short loc_64f5d3
push esi
push edi
call near ptr CCarEnterExit__ComputeTargetDoorToExit
add esp, 8
push eax
mov eax, dword ptr [esp + 04Ch]
push edi
push eax
lea ecx, [esp + 01Ch]
call near ptr CEventPedEnteredMyVehicle__ctor
mov esi, dword ptr [esi + 047Ch]
push 0
lea ecx, [esp + 014h]
push ecx
lea ecx, [esi + 068h]
mov dword ptr [esp + 040h], 0
call near ptr _ZN11CEventGroup3AddER6CEventb
lea ecx, [esp + 010h]
mov dword ptr [esp + 038h], 0FFFFFFFFh
call near ptr CEventPedEnteredMyVehicle__dtor
loc_64f5d3:
movzx edx, byte ptr [edi + 0488h]
inc ebx
add ebp, 4
cmp ebx, edx
jl short loc_64f572
pop esi
pop ebp
loc_64f5e4:
mov ecx, dword ptr [esp + 028h]
pop edi
pop ebx
mov dword ptr fs:[0], ecx
add esp, 02Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
