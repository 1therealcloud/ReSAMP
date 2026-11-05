.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN15CTaskSimpleAnimD2Ev:near
extern _ZN6CWorld6RemoveEP7CEntity:near
extern _ZN7CObject14nNoTempObjectsE:byte
extern _ZTV29CTaskSimplePlayHandSignalAnim:byte
extern _eh_handler_61aeb0:near
public _ZN29CTaskSimplePlayHandSignalAnimD2Ev
public loc_61aef8
public loc_61aeff
public loc_61af1c
public loc_61af23
.text segment byte public use32 'CODE'
_ZN29CTaskSimplePlayHandSignalAnimD2Ev:
push -1
push offset _eh_handler_61aeb0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
mov dword ptr [esi], offset _ZTV29CTaskSimplePlayHandSignalAnim
mov eax, dword ptr [esi + 01Ch]
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_61aeff
push eax
call near ptr _ZN6CWorld6RemoveEP7CEntity
mov ecx, dword ptr [esi + 01Ch]
add esp, 4
test ecx, ecx
je short loc_61aef8
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_61aef8:
dec word ptr ds:[_ZN7CObject14nNoTempObjectsE]
loc_61aeff:
mov eax, dword ptr [esi + 020h]
test eax, eax
je short loc_61af23
push eax
call near ptr _ZN6CWorld6RemoveEP7CEntity
mov ecx, dword ptr [esi + 020h]
add esp, 4
test ecx, ecx
je short loc_61af1c
mov edx, dword ptr [ecx]
push 1
call dword ptr [edx]
loc_61af1c:
dec word ptr ds:[_ZN7CObject14nNoTempObjectsE]
loc_61af23:
mov ecx, esi
mov dword ptr [esp + 010h], 0FFFFFFFFh
call near ptr _ZN15CTaskSimpleAnimD2Ev
mov ecx, dword ptr [esp + 8]
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
