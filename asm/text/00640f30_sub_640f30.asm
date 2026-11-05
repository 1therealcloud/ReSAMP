.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0CTaskComplexCarDriveMissionFleeScene@@QAE@PAVCVehicle@@@Z:near
extern ??0CTaskSimplePause@@QAE@H@Z:near
extern CTaskSimpleSetPedAsAutoDriver__ctor:near
extern CTask_86EAAC__constructor:near
extern _ZN5CTasknwEj:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern _eh_handler_640f30:near
public sub_640f30
public loc_640f85
public loc_640f9e
public loc_640fda
public loc_641014
public loc_641050
public loc_64108c
public loc_6410c4
public loc_6410c6
.text segment byte public use32 'CODE'
sub_640f30:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_640f30
push eax
mov dword ptr fs:[0], esp
push esi
mov esi, ecx
mov ecx, dword ptr [esp + 014h]
xor eax, eax
cmp ecx, 02D6h
push edi
jg near ptr loc_641050
je near ptr loc_641014
cmp ecx, 0CAh
je short loc_640fda
cmp ecx, 02BDh
jne near ptr loc_6410c6
mov ecx, dword ptr [esi + 01Ch]
test ecx, ecx
lea edi, [esi + 01Ch]
je short loc_640f85
push edi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_640f85:
mov eax, dword ptr [esi + 0Ch]
test eax, eax
je short loc_640f9e
mov ecx, dword ptr [eax + 0460h]
test ecx, ecx
je short loc_640f9e
push edi
mov dword ptr [edi], ecx
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_640f9e:
push 050h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je near ptr loc_6410c4
mov ecx, dword ptr [esi + 0Ch]
push ecx
mov ecx, eax
call near ptr CTask_86EAAC__constructor
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 0Ch
ret 8
loc_640fda:
push 018h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 010h], 2
je near ptr loc_6410c4
push 0
mov ecx, eax
call near ptr ??0CTaskSimplePause@@QAE@H@Z
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 0Ch
ret 8
loc_641014:
push 02Ch
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 010h], 3
je near ptr loc_6410c4
mov edx, dword ptr [esi + 0Ch]
push edx
mov ecx, eax
call near ptr ??0CTaskComplexCarDriveMissionFleeScene@@QAE@PAVCVehicle@@@Z
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 0Ch
ret 8
loc_641050:
cmp ecx, 033Bh
je short loc_64108c
cmp ecx, 0516h
jne short loc_6410c6
mov ecx, dword ptr [esp + 01Ch]
xor eax, eax
test ecx, ecx
je short loc_6410c6
mov edx, dword ptr [ecx + 046Ch]
test dh, 1
jne short loc_6410c6
or dword ptr [ecx + 01Ch], 1
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 0Ch
ret 8
loc_64108c:
push 0Ch
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 010h], 1
je short loc_6410c4
mov ecx, dword ptr [esi + 0Ch]
push ecx
mov ecx, eax
call near ptr CTaskSimpleSetPedAsAutoDriver__ctor
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 0Ch
ret 8
loc_6410c4:
xor eax, eax
loc_6410c6:
mov ecx, dword ptr [esp + 8]
pop edi
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 8
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
