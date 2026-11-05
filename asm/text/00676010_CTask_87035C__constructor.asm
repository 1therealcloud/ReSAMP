.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleC2Ev:near
extern __vt__CTask_87035C:byte
public CTask_87035C__constructor
.text segment byte public use32 'CODE'
CTask_87035C__constructor:
push esi
mov esi, ecx
call near ptr _ZN11CTaskSimpleC2Ev
mov ecx, dword ptr [esp + 8]
mov edx, dword ptr [esp + 0Ch]
xor eax, eax
mov dword ptr [esi], offset __vt__CTask_87035C
mov dword ptr [esi + 01Ch], eax
mov dword ptr [esi + 020h], eax
mov byte ptr [esi + 024h], al
mov byte ptr [esi + 025h], al
mov dword ptr [esi + 028h], eax
mov dword ptr [esi + 02Ch], eax
mov byte ptr [esi + 030h], al
mov byte ptr [esi + 031h], al
mov dword ptr [esi + 8], ecx
mov cl, byte ptr [esp + 010h]
mov dword ptr [esi + 014h], eax
mov byte ptr [esi + 035h], al
mov byte ptr [esi + 034h], al
mov byte ptr [esi + 036h], al
mov dword ptr [esi + 0Ch], edx
mov byte ptr [esi + 010h], cl
mov dword ptr [esi + 018h], 0FFFFFFFFh
mov eax, esi
pop esi
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
