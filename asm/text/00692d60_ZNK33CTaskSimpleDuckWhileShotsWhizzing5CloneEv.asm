.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN33CTaskSimpleDuckWhileShotsWhizzingC2Et:near
extern _ZN5CTasknwEj:near
extern _eh_handler_692d60:near
public _ZNK33CTaskSimpleDuckWhileShotsWhizzing5CloneEv
public loc_692db1
.text segment byte public use32 'CODE'
_ZNK33CTaskSimpleDuckWhileShotsWhizzing5CloneEv:
push -1
push offset _eh_handler_692d60
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push 028h
mov esi, ecx
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 4], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_692db1
xor ecx, ecx
mov cx, word ptr [esi + 0Ch]
push ecx
mov ecx, eax
call near ptr _ZN33CTaskSimpleDuckWhileShotsWhizzingC2Et
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_692db1:
mov ecx, dword ptr [esp + 8]
xor eax, eax
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
