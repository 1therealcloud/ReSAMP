.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleD2Ev:near
extern _ZN11CTheScripts14MissionCleanUpE:byte
extern _ZN11CTheScripts18CleanUpThisVehicleEP8CVehicle:near
extern _ZN15CMissionCleanup20RemoveEntityFromListEih:near
extern _ZN6CPools15ms_pVehiclePoolE:byte
extern _ZTV28CTaskSimpleCreateCarAndGetIn:byte
extern _eh_handler_64cea0:near
public _ZN28CTaskSimpleCreateCarAndGetInD2Ev
public loc_64cf14
.text segment byte public use32 'CODE'
_ZN28CTaskSimpleCreateCarAndGetInD2Ev:
push -1
push offset _eh_handler_64cea0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
mov dword ptr [esi], offset _ZTV28CTaskSimpleCreateCarAndGetIn
mov eax, dword ptr [esi + 018h]
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_64cf14
push edi
push eax
call near ptr _ZN11CTheScripts18CleanUpThisVehicleEP8CVehicle
mov edi, dword ptr ds:[_ZN6CPools15ms_pVehiclePoolE]
mov edx, dword ptr [edi]
mov ecx, dword ptr [esi + 018h]
sub ecx, edx
mov eax, 06572EC3h
imul ecx
mov ecx, dword ptr [edi + 4]
sar edx, 6
mov eax, edx
shr eax, 01Fh
add edx, eax
movzx eax, byte ptr [ecx + edx*1]
add esp, 4
shl edx, 8
add eax, edx
push 1
push eax
mov ecx, offset _ZN11CTheScripts14MissionCleanUpE
call near ptr _ZN15CMissionCleanup20RemoveEntityFromListEih
pop edi
loc_64cf14:
mov ecx, esi
mov dword ptr [esp + 010h], 0FFFFFFFFh
call near ptr _ZN11CTaskSimpleD2Ev
mov ecx, dword ptr [esp + 8]
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
