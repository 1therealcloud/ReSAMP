.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0CTaskSimpleGunCtrl@@QAE@PAVCEntity@@PAURwV3D@@PAU3@EGH@Z:near
extern _ZN21CTaskSimpleStandStillC2Eibbf:near
extern _ZN5CFire10ExtinguishEv:near
extern _ZN5CTasknwEj:near
extern _eh_handler_698110:near
extern sub_697600:near
public CTaskComplexExtinguishFires__m20
public loc_698165
public loc_6981d9
public loc_69821c
public loc_698232
public loc_69824e
public loc_69826d
.text segment byte public use32 'CODE'
CTaskComplexExtinguishFires__m20:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_698110
push eax
mov dword ptr fs:[0], esp
push ebx
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
push edi
xor edi, edi
call dword ptr [eax + 010h]
sub eax, 0CBh
je near ptr loc_69824e
sub eax, 02BCh
je short loc_698165
sub eax, 075h
je near ptr loc_69824e
mov eax, edi
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr fs:[0], ecx
pop edi
pop esi
pop ebx
add esp, 0Ch
ret 4
loc_698165:
mov edi, dword ptr [esp + 01Ch]
push edi
mov ecx, esi
call near ptr sub_697600
mov ebx, eax
cmp dword ptr [esi + 0Ch], ebx
jne near ptr loc_698232
movsx ecx, byte ptr [edi + 0718h]
imul ecx, ecx, 01Ch
lea eax, [ecx + edi*1 + 05A0h]
test eax, eax
je short loc_6981d9
cmp dword ptr [eax], 02Ah
jne short loc_6981d9
push 03Ch
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 01Ch], eax
test eax, eax
mov dword ptr [esp + 014h], 0
je short loc_69821c
push -1
push 1
push 5
push 0
add ebx, 4
push ebx
push 0
mov ecx, eax
call near ptr ??0CTaskSimpleGunCtrl@@QAE@PAVCEntity@@PAURwV3D@@PAU3@EGH@Z
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr fs:[0], ecx
pop edi
pop esi
pop ebx
add esp, 0Ch
ret 4
loc_6981d9:
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 01Ch], eax
test eax, eax
mov dword ptr [esp + 014h], 1
je short loc_69821c
push 041000000h
push 0
push 0
push 07D0h
mov ecx, eax
call near ptr _ZN21CTaskSimpleStandStillC2Eibbf
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr fs:[0], ecx
pop edi
pop esi
pop ebx
add esp, 0Ch
ret 4
loc_69821c:
xor eax, eax
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr fs:[0], ecx
pop edi
pop esi
pop ebx
add esp, 0Ch
ret 4
loc_698232:
mov edx, dword ptr [esi]
push edi
mov ecx, esi
call dword ptr [edx + 024h]
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr fs:[0], ecx
pop edi
pop esi
pop ebx
add esp, 0Ch
ret 4
loc_69824e:
mov edi, dword ptr [esp + 01Ch]
push edi
mov ecx, esi
call near ptr sub_697600
mov ecx, dword ptr [esi + 0Ch]
cmp eax, ecx
jne short loc_69826d
call near ptr _ZN5CFire10ExtinguishEv
mov dword ptr [esi + 0Ch], 0
loc_69826d:
mov eax, dword ptr [esi]
push edi
mov ecx, esi
call dword ptr [eax + 024h]
mov ecx, dword ptr [esp + 0Ch]
pop edi
pop esi
mov dword ptr fs:[0], ecx
pop ebx
add esp, 0Ch
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
