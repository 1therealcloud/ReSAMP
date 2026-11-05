.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplexFleePoint__ctor:near
extern _ZN5CTasknwEj:near
extern _eh_handler_65ba30:near
public sub_65ba30
public loc_65ba5e
public loc_65ba60
public loc_65ba72
.text segment byte public use32 'CODE'
sub_65ba30:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_65ba30
push eax
mov dword ptr fs:[0], esp
push esi
mov esi, ecx
mov ecx, dword ptr [esp + 014h]
xor eax, eax
cmp ecx, 038Ch
je short loc_65ba72
cmp ecx, 0516h
jne short loc_65ba60
loc_65ba5e:
xor eax, eax
loc_65ba60:
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 4
loc_65ba72:
push 03Ch
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 014h], eax
test eax, eax
mov dword ptr [esp + 0Ch], 0
je short loc_65ba5e
mov ecx, dword ptr [esi + 01Ch]
mov edx, dword ptr [esi + 02Ch]
push ecx
xor ecx, ecx
mov cl, byte ptr [esi + 030h]
push edx
add esi, 010h
push ecx
push esi
mov ecx, eax
call near ptr CTaskComplexFleePoint__ctor
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
