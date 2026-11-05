.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN18CTaskComplexWander18CreateFirstSubTaskEP4CPed:near
extern _ZN21CTaskSimpleStandStillC2Eibbf:near
extern _ZN25CTaskComplexPolicePursuitC2Ev:near
extern _ZN5CTasknwEj:near
extern _eh_handler_674750:near
extern sub_66b160:near
public _ZN21CTaskComplexWanderCop18CreateFirstSubTaskEP4CPed
public loc_6747c6
public loc_6747db
public loc_67481b
public loc_67483a
.text segment byte public use32 'CODE'
_ZN21CTaskComplexWanderCop18CreateFirstSubTaskEP4CPed:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_674750
push eax
mov dword ptr fs:[0], esp
push esi
push edi
mov edi, dword ptr [esp + 018h]
cmp dword ptr [edi + 0598h], 6
mov esi, ecx
jne near ptr loc_67483a
mov al, byte ptr [edi + 079Ch]
test al, al
je short loc_6747db
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_6747c6
push 041000000h
push 0
push 1
push 0186A0h
mov ecx, eax
call near ptr _ZN21CTaskSimpleStandStillC2Eibbf
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 0Ch
ret 4
loc_6747c6:
xor eax, eax
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 0Ch
ret 4
loc_6747db:
push edi
mov ecx, esi
call near ptr sub_66b160
test al, al
je short loc_67481b
push 018h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 010h], 1
je short loc_6747c6
mov ecx, eax
call near ptr _ZN25CTaskComplexPolicePursuitC2Ev
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 0Ch
ret 4
loc_67481b:
mov ecx, dword ptr [esi + 028h]
test ecx, ecx
je short loc_67483a
mov eax, dword ptr [ecx]
call dword ptr [eax + 4]
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 0Ch
ret 4
loc_67483a:
mov ecx, esi
push edi
call near ptr _ZN18CTaskComplexWander18CreateFirstSubTaskEP4CPed
mov ecx, dword ptr [esp + 8]
pop edi
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
