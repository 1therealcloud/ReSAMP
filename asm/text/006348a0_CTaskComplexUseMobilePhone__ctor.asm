.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern __vt__CTaskComplexUseMobilePhone:byte
public CTaskComplexUseMobilePhone__ctor
.text segment byte public use32 'CODE'
CTaskComplexUseMobilePhone__ctor:
push esi
mov esi, ecx
call near ptr _ZN12CTaskComplexC2Ev
mov eax, dword ptr [esp + 8]
mov dword ptr [esi + 0Ch], eax
xor eax, eax
mov dword ptr [esi], offset __vt__CTaskComplexUseMobilePhone
mov dword ptr [esi + 010h], eax
mov dword ptr [esi + 014h], eax
mov byte ptr [esi + 018h], al
mov byte ptr [esi + 019h], al
mov byte ptr [esi + 01Ch], al
mov byte ptr [esi + 01Dh], al
mov eax, esi
pop esi
ret 4
db 090h
.text ends
end
