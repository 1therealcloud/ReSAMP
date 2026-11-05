.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleC2Ev:near
extern __vt__CTask_86D594:byte
public CTask_86D594__constructor
.text segment byte public use32 'CODE'
CTask_86D594__constructor:
push esi
mov esi, ecx
call near ptr _ZN11CTaskSimpleC2Ev
mov dl, byte ptr [esi + 0Ch]
mov cl, byte ptr [esp + 020h]
and cl, 1
shl cl, 2
and dl, 0F8h
or cl, dl
mov edx, dword ptr [esp + 0Ch]
mov byte ptr [esi + 0Ch], cl
mov ecx, dword ptr [esp + 8]
xor eax, eax
mov dword ptr [esi + 010h], ecx
mov ecx, dword ptr [esp + 010h]
mov dword ptr [esi + 014h], edx
mov edx, dword ptr [esp + 014h]
mov dword ptr [esi + 8], eax
mov dword ptr [esi + 048h], ecx
mov ecx, dword ptr [esp + 018h]
mov dword ptr [esi], offset __vt__CTask_86D594
mov dword ptr [esi + 060h], eax
mov dword ptr [esi + 064h], eax
mov byte ptr [esi + 068h], al
mov byte ptr [esi + 069h], al
mov dword ptr [esi + 04Ch], edx
mov edx, dword ptr [esp + 01Ch]
mov dword ptr [esi + 044h], eax
mov dword ptr [esi + 018h], eax
mov word ptr [esi + 06Ch], 01A8h
mov dword ptr [esi + 050h], ecx
mov dword ptr [esi + 05Ch], edx
mov eax, esi
pop esi
ret 01Ch
.text ends
end
