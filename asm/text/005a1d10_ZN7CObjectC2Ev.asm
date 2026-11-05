.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CObject4InitEv:near
extern _ZN9CPhysicalC2Ev:near
extern _ZTV7CObject:byte
extern _eh_handler_5a1d10:near
public _ZN7CObjectC2Ev
.text segment byte public use32 'CODE'
_ZN7CObjectC2Ev:
push -1
push offset _eh_handler_5a1d10
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
call near ptr _ZN9CPhysicalC2Ev
mov ecx, esi
mov dword ptr [esp + 010h], 0
mov dword ptr [esi], offset _ZTV7CObject
mov dword ptr [esi + 0170h], 0
call near ptr _ZN7CObject4InitEv
mov ecx, dword ptr [esp + 8]
mov byte ptr [esi + 013Ch], 0
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
