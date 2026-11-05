.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ThePaths:byte
extern sub_451b70:near
public _ZN18CTaskComplexWander15UpdatePathNodesEPK4CPedhR12CNodeAddressS4_Rh
public loc_669ef2
public loc_669ef5
.text segment byte public use32 'CODE'
_ZN18CTaskComplexWander15UpdatePathNodesEPK4CPedhR12CNodeAddressS4_Rh:
mov ecx, dword ptr [esp + 010h]
mov eax, dword ptr [ecx]
mov edx, dword ptr [esp + 4]
push esi
mov esi, dword ptr [esp + 010h]
mov dword ptr [esi], eax
mov word ptr [ecx], 0FFFFh
mov eax, dword ptr [edx + 014h]
test eax, eax
je short loc_669ef2
add eax, 030h
jmp short loc_669ef5
loc_669ef2:
lea eax, [edx + 4]
loc_669ef5:
mov edx, dword ptr [esp + 018h]
push edx
mov edx, dword ptr [esp + 010h]
push edx
mov edx, dword ptr [eax]
push ecx
push esi
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 4], edx
mov dword ptr [ecx + 8], eax
push 1
mov ecx, offset ThePaths
call near ptr sub_451b70
pop esi
ret 014h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
