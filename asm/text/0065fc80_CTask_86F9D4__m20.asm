.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplexSmartFleeEntity__ctor:near
extern CTaskComplexTrackEntity__ctor:near
extern _ZN5CTasknwEj:near
extern _eh_handler_65fc80:near
extern unk_859f80:byte
extern unk_86f674:byte
extern unk_86f678:byte
extern unk_c18cf0:byte
public CTask_86F9D4__m20
public loc_65fcbc
public loc_65fd2a
public loc_65fd3d
public loc_65fd50
public loc_65fdb0
.text segment byte public use32 'CODE'
CTask_86F9D4__m20:
push -1
push offset _eh_handler_65fc80
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov eax, dword ptr [esi + 010h]
test eax, eax
push edi
je near ptr loc_65fdb0
mov ecx, dword ptr [esi + 8]
test ecx, ecx
je short loc_65fcbc
mov eax, dword ptr [ecx]
call dword ptr [eax + 010h]
cmp eax, 038Fh
je near ptr loc_65fdb0
loc_65fcbc:
mov ecx, dword ptr [esi + 010h]
fld dword ptr [ecx + 04C0h]
fcomp dword ptr ds:[unk_859f80]
fnstsw ax
test ah, 5
jp short loc_65fd2a
push 040h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 8], eax
test eax, eax
mov dword ptr [esp + 014h], 0
je near ptr loc_65fdb0
mov edx, dword ptr ds:[unk_c18cf0]
mov ecx, dword ptr ds:[unk_86f678]
push edx
mov edx, dword ptr ds:[unk_86f674]
push ecx
mov ecx, dword ptr [esi + 010h]
push edx
push 041F00000h
push 0
push ecx
mov ecx, eax
call near ptr CTaskComplexSmartFleeEntity__ctor
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 010h
ret 4
loc_65fd2a:
mov ecx, dword ptr [esi + 8]
test ecx, ecx
je short loc_65fd3d
mov edx, dword ptr [ecx]
call dword ptr [edx + 010h]
cmp eax, 04BCh
je short loc_65fdb0
loc_65fd3d:
mov ecx, dword ptr [esi + 8]
test ecx, ecx
je short loc_65fd50
mov eax, dword ptr [ecx]
call dword ptr [eax + 010h]
cmp eax, 039Dh
je short loc_65fdb0
loc_65fd50:
push 058h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 8], eax
test eax, eax
mov dword ptr [esp + 014h], 1
je short loc_65fdb0
push 1
push 042200000h
push 041200000h
push -1
push 1
sub esp, 0Ch
lea ecx, [esi + 024h]
mov edi, dword ptr [ecx]
mov edx, esp
mov dword ptr [edx], edi
mov edi, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [edx + 4], edi
mov dword ptr [edx + 8], ecx
mov edx, dword ptr [esi + 010h]
push edx
mov ecx, eax
call near ptr CTaskComplexTrackEntity__ctor
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 010h
ret 4
loc_65fdb0:
mov ecx, dword ptr [esp + 0Ch]
pop edi
xor eax, eax
mov dword ptr fs:[0], ecx
pop esi
add esp, 010h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
