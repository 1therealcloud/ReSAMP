.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleC2Ev:near
extern __vt__CTask_870338:byte
public CTask_870338__constructor
.text segment byte public use32 'CODE'
CTask_870338__constructor:
push esi
mov esi, ecx
call near ptr _ZN11CTaskSimpleC2Ev
mov edx, dword ptr [esp + 0Ch]
mov ecx, dword ptr [esp + 8]
xor eax, eax
mov dword ptr [esi], offset __vt__CTask_870338
mov dword ptr [esi + 01Ch], eax
mov dword ptr [esi + 020h], eax
mov byte ptr [esi + 024h], al
mov byte ptr [esi + 025h], al
mov dword ptr [esi + 0Ch], edx
mov dl, byte ptr [esp + 010h]
neg dl
mov dword ptr [esi + 8], ecx
mov cl, byte ptr [esp + 014h]
mov dword ptr [esi + 014h], eax
mov byte ptr [esi + 029h], al
mov byte ptr [esi + 028h], al
mov byte ptr [esi + 02Ah], al
sbb edx, edx
and edx, 3
add edx, 0151h
mov byte ptr [esi + 011h], cl
mov dword ptr [esi + 018h], 0FFFFFFFFh
mov dword ptr [esi + 02Ch], edx
mov eax, esi
pop esi
ret 010h
db 090h,090h
.text ends
end
