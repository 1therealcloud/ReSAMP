.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleC2Ev:near
extern _ZN12CAnimManager17GetAnimationBlockEPKc:near
extern __vt__CTaskSimpleDie:byte
extern _eh_handler_62fa60:near
extern _getIfpAnimationByName:near
public CTaskSimpleDie__ctor_0
.text segment byte public use32 'CODE'
CTaskSimpleDie__ctor_0:
push -1
push offset _eh_handler_62fa60
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
call near ptr _ZN11CTaskSimpleC2Ev
mov ecx, dword ptr [esp + 020h]
mov edx, dword ptr [esp + 024h]
mov dword ptr [esi + 014h], ecx
mov ecx, dword ptr [esp + 028h]
mov dword ptr [esi + 01Ch], ecx
mov cl, byte ptr [esi + 020h]
xor eax, eax
mov dword ptr [esi + 018h], edx
mov edx, dword ptr [esp + 01Ch]
and cl, 0FCh
push edx
mov dword ptr [esp + 014h], eax
mov dword ptr [esi], offset __vt__CTaskSimpleDie
mov dword ptr [esi + 8], eax
mov dword ptr [esi + 0Ch], 0Fh
mov dword ptr [esi + 010h], eax
mov byte ptr [esi + 020h], cl
mov dword ptr [esi + 024h], eax
call near ptr _ZN12CAnimManager17GetAnimationBlockEPKc
push eax
mov eax, dword ptr [esp + 020h]
push eax
call near ptr _getIfpAnimationByName
mov ecx, dword ptr [esp + 014h]
mov dword ptr [esi + 010h], eax
add esp, 0Ch
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 014h
db 090h,090h,090h,090h,090h
.text ends
end
