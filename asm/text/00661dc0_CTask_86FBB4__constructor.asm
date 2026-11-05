.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern __vt__CTask_86FBB4:byte
extern _eh_handler_661dc0:near
extern unk_86f8f8:byte
public CTask_86FBB4__constructor
public loc_661e7c
.text segment byte public use32 'CODE'
CTask_86FBB4__constructor:
push -1
push offset _eh_handler_661dc0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
push edi
mov dword ptr [esp + 8], esi
call near ptr _ZN12CTaskComplexC2Ev
mov ecx, dword ptr [esp + 01Ch]
mov edx, dword ptr [esp + 020h]
mov dword ptr [esi + 0Ch], ecx
mov ecx, dword ptr [esp + 024h]
mov dword ptr [esi + 010h], edx
mov edx, dword ptr [esp + 028h]
mov dword ptr [esi + 014h], ecx
mov ecx, dword ptr [esp + 02Ch]
mov dword ptr [esi + 018h], edx
mov edx, dword ptr [esp + 030h]
xor eax, eax
mov dword ptr [esi], offset __vt__CTask_86FBB4
mov dword ptr [esi + 01Ch], ecx
mov dword ptr [esi + 020h], eax
mov dword ptr [esi + 024h], edx
lea edi, [esi + 0Ch]
mov dword ptr [esi + 028h], eax
mov dword ptr [esi + 02Ch], eax
mov byte ptr [esi + 030h], al
mov byte ptr [esi + 031h], al
mov dword ptr [esi + 034h], eax
mov dword ptr [esi + 038h], eax
mov byte ptr [esi + 03Ch], al
mov byte ptr [esi + 03Dh], al
mov dword ptr [esi + 040h], offset unk_86f8f8
mov dword ptr [esp + 014h], eax
mov dword ptr [esi + 044h], eax
mov dword ptr [esi + 048h], eax
mov dword ptr [esi + 04Ch], eax
mov cl, byte ptr [esp + 038h]
mov dl, byte ptr [esi + 054h]
and cl, 1
shl cl, 1
and dl, 0F0h
or cl, dl
mov dl, byte ptr [esp + 034h]
and dl, 1
or cl, dl
mov byte ptr [esi + 054h], cl
mov ecx, dword ptr [edi]
cmp ecx, eax
mov byte ptr [esp + 014h], 1
mov dword ptr [esi + 050h], 6
je short loc_661e7c
push edi
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_661e7c:
mov ecx, dword ptr [esp + 0Ch]
pop edi
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 020h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
