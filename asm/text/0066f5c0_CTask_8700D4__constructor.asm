.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern __vt__CTask_8700D4:byte
public CTask_8700D4__constructor
.text segment byte public use32 'CODE'
CTask_8700D4__constructor:
push esi
mov esi, ecx
call near ptr _ZN12CTaskComplexC2Ev
mov eax, dword ptr [esp + 8]
mov cl, byte ptr [esp + 0Ch]
mov edx, dword ptr [esp + 018h]
mov dword ptr [esi + 0Ch], eax
mov byte ptr [esi + 010h], cl
mov dword ptr [esi + 014h], edx
mov dl, byte ptr [esp + 014h]
mov eax, 0FFFFh
mov word ptr [esi + 018h], ax
mov word ptr [esi + 01Ch], ax
mov cl, byte ptr [esi + 024h]
xor eax, eax
mov dword ptr [esi + 020h], eax
mov dword ptr [esi], offset __vt__CTask_8700D4
and cl, 0F0h
and dl, 1
or cl, dl
mov byte ptr [esi + 024h], cl
mov dword ptr [esi + 028h], eax
mov dword ptr [esi + 02Ch], eax
mov byte ptr [esi + 030h], al
mov byte ptr [esi + 031h], al
mov eax, dword ptr [esp + 010h]
mov dword ptr [esi + 034h], eax
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 02Ch], eax
mov dword ptr [esi + 028h], ecx
mov byte ptr [esi + 030h], 1
mov eax, esi
pop esi
ret 014h
.text ends
end
