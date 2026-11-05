.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern __vt__CTask_8702E8:byte
public CTask_8702E8__constructor
.text segment byte public use32 'CODE'
CTask_8702E8__constructor:
push esi
mov esi, ecx
call near ptr _ZN12CTaskComplexC2Ev
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [esp + 0Ch]
mov edx, dword ptr [esp + 010h]
mov dword ptr [esi + 0Ch], eax
mov al, byte ptr [esp + 014h]
mov byte ptr [esi + 018h], al
mov dword ptr [esi], offset __vt__CTask_8702E8
mov dword ptr [esi + 010h], ecx
mov dword ptr [esi + 014h], edx
mov eax, esi
pop esi
ret 010h
.text ends
end
