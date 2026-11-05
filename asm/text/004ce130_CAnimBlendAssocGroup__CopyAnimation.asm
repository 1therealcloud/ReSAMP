.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CAnimBlendAssociation__constructor:near
extern _Znwj:near
extern _eh_handler_4ce130:near
extern sub_4d41c0:near
public CAnimBlendAssocGroup__CopyAnimation
public loc_4ce199
.text segment byte public use32 'CODE'
CAnimBlendAssocGroup__CopyAnimation:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_4ce130
push eax
mov eax, dword ptr [esp + 010h]
mov dword ptr fs:[0], esp
mov edx, dword ptr [ecx + 0Ch]
mov ecx, dword ptr [ecx + 4]
sub eax, edx
lea eax, [eax + eax*4]
push esi
lea esi, [ecx + eax*4]
test esi, esi
je short loc_4ce199
mov eax, dword ptr [esi + 010h]
push eax
call near ptr sub_4d41c0
push 03Ch
call near ptr _Znwj
add esp, 8
mov dword ptr [esp + 014h], eax
test eax, eax
mov dword ptr [esp + 0Ch], 0
je short loc_4ce199
push esi
mov ecx, eax
call near ptr CAnimBlendAssociation__constructor
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 4
loc_4ce199:
mov ecx, dword ptr [esp + 4]
xor eax, eax
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 4
db 090h,090h,090h
.text ends
end
