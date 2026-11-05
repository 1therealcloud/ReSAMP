.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleC2Ev:near
extern _ZTV23CTaskSimpleRunTimedAnim:byte
public CTaskSimpleRunTimedAnim__ctor_0
.text segment byte public use32 'CODE'
CTaskSimpleRunTimedAnim__ctor_0:
push esi
mov esi, ecx
call near ptr _ZN11CTaskSimpleC2Ev
mov dl, byte ptr [esi + 0Ch]
mov cl, byte ptr [esp + 01Ch]
and cl, 1
shl cl, 2
and dl, 0F8h
or cl, dl
mov edx, dword ptr [esp + 0Ch]
mov byte ptr [esi + 0Ch], cl
mov ecx, dword ptr [esp + 8]
mov dword ptr [esi + 010h], ecx
mov ecx, dword ptr [esp + 010h]
mov dword ptr [esi + 014h], edx
mov edx, dword ptr [esp + 014h]
mov dword ptr [esi + 018h], ecx
mov ecx, dword ptr [esp + 018h]
xor eax, eax
mov dword ptr [esi + 8], eax
mov dword ptr [esi], offset _ZTV23CTaskSimpleRunTimedAnim
mov dword ptr [esi + 01Ch], edx
mov dword ptr [esi + 020h], ecx
mov dword ptr [esi + 024h], eax
mov dword ptr [esi + 028h], eax
mov byte ptr [esi + 02Ch], al
mov byte ptr [esi + 02Dh], al
mov word ptr [esi + 030h], 0192h
mov eax, esi
pop esi
ret 018h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
