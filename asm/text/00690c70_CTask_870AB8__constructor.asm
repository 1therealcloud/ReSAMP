.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleC2Ev:near
extern __vt__CTask_870AB8:byte
public CTask_870AB8__constructor
.text segment byte public use32 'CODE'
CTask_870AB8__constructor:
push esi
mov esi, ecx
call near ptr _ZN11CTaskSimpleC2Ev
mov ecx, dword ptr [esp + 8]
xor eax, eax
mov dword ptr [esi], offset __vt__CTask_870AB8
mov dword ptr [esi + 8], eax
mov dword ptr [esi + 0Ch], eax
mov byte ptr [esi + 010h], al
mov byte ptr [esi + 011h], al
mov eax, dword ptr [esp + 0Ch]
mov dword ptr [esi + 018h], eax
mov dword ptr [esi + 014h], ecx
mov eax, esi
pop esi
ret 8
.text ends
end
