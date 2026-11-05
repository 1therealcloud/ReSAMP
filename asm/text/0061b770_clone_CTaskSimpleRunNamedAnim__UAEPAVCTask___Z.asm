.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskSimpleRunNamedAnim__ctor:near
extern _ZN5CTasknwEj:near
extern _eh_handler_61b770:near
public ?clone@CTaskSimpleRunNamedAnim@@UAEPAVCTask@@@Z
public loc_61b7f8
.text segment byte public use32 'CODE'
?clone@CTaskSimpleRunNamedAnim@@UAEPAVCTask@@@Z:
push -1
push offset _eh_handler_61b770
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push 064h
mov esi, ecx
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 4], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_61b7f8
mov dl, byte ptr [esi + 0Ch]
xor ecx, ecx
mov cl, dl
and cl, 4
shr cl, 2
push ecx
xor ecx, ecx
mov cl, dl
and cl, 020h
shr cl, 5
push ecx
xor ecx, ecx
mov cl, dl
and cl, 010h
shr cl, 4
and dl, 2
shr dl, 1
push ecx
mov ecx, dword ptr [esi + 038h]
push edx
mov edx, dword ptr [esi + 040h]
push edx
mov edx, dword ptr [esi + 05Ch]
push ecx
push edx
lea ecx, [esi + 028h]
push ecx
add esi, 010h
push esi
mov ecx, eax
call near ptr CTaskSimpleRunNamedAnim__ctor
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_61b7f8:
mov ecx, dword ptr [esp + 8]
xor eax, eax
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
