.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN21CTaskSimpleStandStillC2Eibbf:near
extern _ZN5CTasknwEj:near
extern _eh_handler_681f20:near
extern sub_4e50e0:near
extern sub_5e0480:near
public _ZN19CTaskComplexPartner18CreateFirstSubTaskEP4CPed
public loc_681f72
public loc_681f76
public loc_681fbc
.text segment byte public use32 'CODE'
_ZN19CTaskComplexPartner18CreateFirstSubTaskEP4CPed:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_681f20
push eax
mov dword ptr fs:[0], esp
push esi
mov esi, ecx
mov al, byte ptr [esi + 058h]
test al, al
push edi
mov edi, dword ptr [esp + 018h]
je short loc_681f76
cmp dword ptr [esi + 034h], 04B4h
jne short loc_681f76
mov al, byte ptr [esi + 074h]
test al, al
je short loc_681f76
mov eax, dword ptr [esi + 038h]
push eax
push edi
call near ptr sub_4e50e0
add esp, 8
test al, al
jne short loc_681f72
mov al, byte ptr [esi + 075h]
test al, al
je short loc_681fbc
mov byte ptr [esi + 074h], 0
jmp short loc_681f76
loc_681f72:
mov byte ptr [esi + 076h], 1
loc_681f76:
mov ecx, edi
call near ptr sub_5e0480
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_681fbc
push 041000000h
push 0
push 0
push 032h
mov ecx, eax
call near ptr _ZN21CTaskSimpleStandStillC2Eibbf
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 0Ch
ret 4
loc_681fbc:
mov ecx, dword ptr [esp + 8]
pop edi
xor eax, eax
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
