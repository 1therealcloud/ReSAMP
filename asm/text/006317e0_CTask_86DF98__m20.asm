.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN18CTaskSimpleRunAnimC2E12AssocGroupId11AnimationIdfb:near
extern _ZN21CTaskSimpleStandStillC2Eibbf:near
extern _ZN5CTasknwEj:near
extern _eh_handler_6317e0:near
extern random:near
public CTask_86DF98__m20
public loc_63186d
public loc_6318b4
.text segment byte public use32 'CODE'
CTask_86DF98__m20:
push -1
push offset _eh_handler_6317e0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 8]
test ecx, ecx
je short loc_63186d
mov eax, dword ptr [ecx]
call dword ptr [eax + 010h]
cmp eax, 0CBh
je short loc_63186d
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [ecx]
call dword ptr [edx + 010h]
cmp eax, 0190h
jne near ptr loc_6318b4
push 01388h
push 0BB8h
call near ptr random
push 020h
mov esi, eax
call near ptr _ZN5CTasknwEj
add esp, 0Ch
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 010h], 1
je short loc_6318b4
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
loc_63186d:
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 4], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_6318b4
mov ecx, dword ptr [esp + 018h]
mov edx, dword ptr [ecx + 04D4h]
push 0
push 040800000h
push 4
push edx
mov ecx, eax
call near ptr _ZN18CTaskSimpleRunAnimC2E12AssocGroupId11AnimationIdfb
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
loc_6318b4:
mov ecx, dword ptr [esp + 8]
xor eax, eax
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
