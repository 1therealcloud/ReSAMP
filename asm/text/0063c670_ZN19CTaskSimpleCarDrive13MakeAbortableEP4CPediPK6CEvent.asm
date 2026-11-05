.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CCarEnterExit__ComputeTargetDoorToExit:near
extern _ZN16IKChainManager_c11AbortLookAtEP4CPedi:near
extern _ZN16IKChainManager_c9IsLookingEP4CPed:near
extern _ZN23CTaskSimpleCarSetPedOut10ProcessPedEP4CPed:near
extern _ZN23CTaskSimpleCarSetPedOutC2EP8CVehicleib:near
extern _ZN23CTaskSimpleCarSetPedOutD2Ev:near
extern _eh_handler_63c670:near
extern g_ikChainMan:byte
public _ZN19CTaskSimpleCarDrive13MakeAbortableEP4CPediPK6CEvent
public loc_63c6f0
public loc_63c70b
public loc_63c72a
public loc_63c73f
.text segment byte public use32 'CODE'
_ZN19CTaskSimpleCarDrive13MakeAbortableEP4CPediPK6CEvent:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_63c670
push eax
mov eax, dword ptr [esp + 014h]
mov dword ptr fs:[0], esp
sub esp, 018h
cmp eax, 2
push edi
mov edi, ecx
jne near ptr loc_63c73f
push esi
mov esi, dword ptr [esp + 030h]
mov eax, dword ptr [esi + 046Ch]
test ah, 1
je short loc_63c70b
mov eax, dword ptr [esi + 058Ch]
test eax, eax
je short loc_63c70b
push esi
push eax
call near ptr CCarEnterExit__ComputeTargetDoorToExit
add esp, 8
push 0
push eax
mov eax, dword ptr [edi + 8]
push eax
lea ecx, [esp + 014h]
call near ptr _ZN23CTaskSimpleCarSetPedOutC2EP8CVehicleib
mov ecx, dword ptr [esi + 058Ch]
cmp dword ptr [ecx + 0590h], 9
mov dword ptr [esp + 028h], 0
jne short loc_63c6f0
mov eax, dword ptr [esp + 038h]
test eax, eax
je short loc_63c6f0
mov byte ptr [esp + 01Ah], 1
loc_63c6f0:
push esi
lea ecx, [esp + 0Ch]
call near ptr _ZN23CTaskSimpleCarSetPedOut10ProcessPedEP4CPed
lea ecx, [esp + 8]
mov dword ptr [esp + 028h], 0FFFFFFFFh
call near ptr _ZN23CTaskSimpleCarSetPedOutD2Ev
loc_63c70b:
push esi
mov ecx, offset g_ikChainMan
call near ptr _ZN16IKChainManager_c9IsLookingEP4CPed
test al, al
je short loc_63c72a
push 0FAh
push esi
mov ecx, offset g_ikChainMan
call near ptr _ZN16IKChainManager_c11AbortLookAtEP4CPedi
loc_63c72a:
pop esi
mov al, 1
pop edi
mov ecx, dword ptr [esp + 018h]
mov dword ptr fs:[0], ecx
add esp, 024h
ret 0Ch
loc_63c73f:
mov al, byte ptr [edi + 05Ch]
mov ecx, dword ptr [esp + 01Ch]
or al, 8
mov byte ptr [edi + 05Ch], al
xor eax, eax
mov al, byte ptr [edi + 05Ch]
pop edi
mov dword ptr fs:[0], ecx
shr eax, 5
not eax
and eax, 1
add esp, 024h
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
