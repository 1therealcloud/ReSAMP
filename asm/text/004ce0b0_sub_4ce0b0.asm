.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CAnimBlendAssociation__constructor:near
extern _Znwj:near
extern _eh_handler_4ce0b0:near
extern sub_4ce040:near
extern sub_4d41c0:near
public sub_4ce0b0
public loc_4ce113
.text segment byte public use32 'CODE'
sub_4ce0b0:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_4ce0b0
push eax
mov eax, dword ptr [esp + 010h]
mov dword ptr fs:[0], esp
push esi
push eax
call near ptr sub_4ce040
mov esi, eax
test esi, esi
je short loc_4ce113
mov eax, dword ptr [esi + 010h]
push eax
call near ptr sub_4d41c0
push 03Ch
call near ptr _Znwj
add esp, 8
mov dword ptr [esp + 014h], eax
test eax, eax
mov dword ptr [esp + 0Ch], 0
je short loc_4ce113
push esi
mov ecx, eax
call near ptr CAnimBlendAssociation__constructor
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 4
loc_4ce113:
mov ecx, dword ptr [esp + 4]
xor eax, eax
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
