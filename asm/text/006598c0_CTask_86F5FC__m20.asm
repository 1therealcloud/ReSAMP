.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0CTaskSimpleGunCtrl@@QAE@PAVCEntity@@PAURwV3D@@PAU3@EGH@Z:near
extern _ZN5CTasknwEj:near
extern _eh_handler_6598c0:near
public CTask_86F5FC__m20
public loc_65990e
public loc_65994a
public loc_65995f
.text segment byte public use32 'CODE'
CTask_86F5FC__m20:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_6598c0
push eax
mov dword ptr fs:[0], esp
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
push edi
xor edi, edi
call dword ptr [eax + 010h]
sub eax, 0387h
je short loc_65990e
sub eax, 075h
jne short loc_65995f
mov eax, dword ptr [esp + 018h]
mov edx, dword ptr [esi]
push eax
mov ecx, esi
call dword ptr [edx + 024h]
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 0Ch
ret 4
loc_65990e:
push 03Ch
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
cmp eax, edi
mov dword ptr [esp + 010h], edi
je short loc_65994a
push -1
push 1
push 4
push edi
add esi, 0Ch
push esi
push edi
mov ecx, eax
call near ptr ??0CTaskSimpleGunCtrl@@QAE@PAVCEntity@@PAURwV3D@@PAU3@EGH@Z
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 0Ch
ret 4
loc_65994a:
xor eax, eax
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 0Ch
ret 4
loc_65995f:
mov ecx, dword ptr [esp + 8]
mov eax, edi
pop edi
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
