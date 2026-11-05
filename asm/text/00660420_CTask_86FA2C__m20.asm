.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN21CTaskSimpleStandStillC2Eibbf:near
extern _ZN35CTaskComplexTurnToFaceEntityOrCoordC2EP7CEntityff:near
extern _ZN5CTasknwEj:near
extern __ftol2:near
extern _eh_handler_660420:near
extern _rand:near
extern unk_858b14:byte
extern unk_859948:byte
extern unk_86fc7c:byte
extern unk_86fc80:byte
public CTask_86FA2C__m20
public loc_6604af
public loc_6604f4
.text segment byte public use32 'CODE'
CTask_86FA2C__m20:
push -1
push offset _eh_handler_660420
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
call dword ptr [eax + 010h]
cmp eax, 0398h
jne short loc_6604af
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 4], eax
fild dword ptr [esp + 4]
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_859948]
call near ptr __ftol2
mov esi, 01F4h
push 020h
sub esi, eax
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 4], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_6604f4
push 041000000h
push 0
push 0
push esi
mov ecx, eax
call near ptr _ZN21CTaskSimpleStandStillC2Eibbf
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
loc_6604af:
push 028h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 4], eax
test eax, eax
mov dword ptr [esp + 010h], 1
je short loc_6604f4
mov ecx, dword ptr ds:[unk_86fc80]
mov edx, dword ptr ds:[unk_86fc7c]
push ecx
mov ecx, dword ptr [esi + 010h]
push edx
push ecx
mov ecx, eax
call near ptr _ZN35CTaskComplexTurnToFaceEntityOrCoordC2EP7CEntityff
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
loc_6604f4:
mov ecx, dword ptr [esp + 8]
xor eax, eax
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
