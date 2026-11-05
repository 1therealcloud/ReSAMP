.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN18CTaskComplexWanderC2Eihbf:near
extern __vt__CTask_85A23C:byte
extern unk_86fcb0:byte
public CTask_85A23C__constructor
.text segment byte public use32 'CODE'
CTask_85A23C__constructor:
mov eax, dword ptr ds:[unk_86fcb0]
mov edx, dword ptr [esp + 8]
push esi
push eax
mov eax, dword ptr [esp + 0Ch]
mov esi, ecx
mov ecx, dword ptr [esp + 014h]
push ecx
push edx
push eax
mov ecx, esi
call near ptr _ZN18CTaskComplexWanderC2Eihbf
xor eax, eax
mov dword ptr [esi], offset __vt__CTask_85A23C
mov dword ptr [esi + 028h], eax
mov dword ptr [esi + 02Ch], eax
mov byte ptr [esi + 030h], al
mov byte ptr [esi + 031h], al
mov dword ptr [esi + 034h], eax
mov eax, esi
pop esi
ret 0Ch
db 090h,090h,090h,090h
.text ends
end
