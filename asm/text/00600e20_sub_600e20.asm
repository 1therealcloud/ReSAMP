.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CPedGroups12GetPedsGroupEPK4CPed:near
extern _ZN11CEventGroup3AddER6CEventb:near
extern _ZN19CEventScriptCommandC2EiP5CTaskb:near
extern _ZN19CEventScriptCommandD2Ev:near
extern _ZNK4CPed8IsPlayerEv:near
extern _eh_handler_600e20:near
extern sub_5f8560:near
public sub_600e20
public loc_600e89
public loc_600ec6
.text segment byte public use32 'CODE'
sub_600e20:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_600e20
push eax
mov dword ptr fs:[0], esp
sub esp, 018h
push ebx
push esi
mov esi, ecx
mov eax, dword ptr [esi]
push edi
push eax
call near ptr _ZN10CPedGroups12GetPedsGroupEPK4CPed
mov ecx, dword ptr [esi]
add esp, 4
mov ebx, eax
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
jne short loc_600e89
test ebx, ebx
je short loc_600e89
mov edi, dword ptr [esp + 034h]
mov ecx, dword ptr [esi]
push edi
push ecx
lea ecx, [ebx + 030h]
call near ptr sub_5f8560
test edi, edi
je short loc_600ec6
mov edx, dword ptr [edi]
push 1
mov ecx, edi
call dword ptr [edx]
pop edi
pop esi
pop ebx
mov ecx, dword ptr [esp + 018h]
mov dword ptr fs:[0], ecx
add esp, 024h
ret 8
loc_600e89:
mov eax, dword ptr [esp + 038h]
mov ecx, dword ptr [esp + 034h]
push eax
push ecx
push 3
lea ecx, [esp + 018h]
call near ptr _ZN19CEventScriptCommandC2EiP5CTaskb
push 0
lea edx, [esp + 010h]
push edx
lea ecx, [esi + 068h]
mov dword ptr [esp + 034h], 0
call near ptr _ZN11CEventGroup3AddER6CEventb
lea ecx, [esp + 0Ch]
mov dword ptr [esp + 02Ch], 0FFFFFFFFh
call near ptr _ZN19CEventScriptCommandD2Ev
loc_600ec6:
mov ecx, dword ptr [esp + 024h]
pop edi
pop esi
pop ebx
mov dword ptr fs:[0], ecx
add esp, 024h
ret 8
db 090h,090h,090h,090h,090h,090h
.text ends
end
