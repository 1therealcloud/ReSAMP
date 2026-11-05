.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CAnimManager17GetAnimationBlockEPKc:near
extern _ZN12CAnimManager22GetAnimationBlockIndexEPKc:near
extern _ZN12CTaskComplexC2Ev:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern __vt__CTaskComplexSunbathe:byte
extern _eh_handler_631f80:near
extern aBeach:byte
extern aSunbathe:byte
public CTaskComplexSunbathe__constructor
public loc_631fea
.text segment byte public use32 'CODE'
CTaskComplexSunbathe__constructor:
push -1
push offset _eh_handler_631f80
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
push edi
mov dword ptr [esp + 8], esi
call near ptr _ZN12CTaskComplexC2Ev
mov cl, byte ptr [esp + 020h]
xor eax, eax
mov byte ptr [esi + 0Ch], cl
mov ecx, dword ptr [esp + 01Ch]
cmp ecx, eax
mov dword ptr [esi], offset __vt__CTaskComplexSunbathe
mov byte ptr [esi + 0Dh], al
mov byte ptr [esi + 0Eh], al
mov byte ptr [esi + 0Fh], al
mov byte ptr [esi + 010h], al
lea edi, [esi + 034h]
mov dword ptr [esi + 014h], eax
mov dword ptr [esi + 018h], eax
mov byte ptr [esi + 01Ch], al
mov byte ptr [esi + 01Dh], al
mov dword ptr [esp + 014h], eax
mov dword ptr [edi], ecx
je short loc_631fea
push edi
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
mov edx, dword ptr [edi]
mov byte ptr [edx + 013Ch], 5
loc_631fea:
push offset aBeach
call near ptr _ZN12CAnimManager17GetAnimationBlockEPKc
push offset aBeach
mov dword ptr [esi + 024h], eax
call near ptr _ZN12CAnimManager22GetAnimationBlockIndexEPKc
push offset aSunbathe
mov dword ptr [esi + 02Ch], eax
call near ptr _ZN12CAnimManager17GetAnimationBlockEPKc
push offset aSunbathe
mov dword ptr [esi + 028h], eax
call near ptr _ZN12CAnimManager22GetAnimationBlockIndexEPKc
mov ecx, dword ptr [esp + 01Ch]
add esp, 010h
mov dword ptr [esi + 030h], eax
pop edi
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
