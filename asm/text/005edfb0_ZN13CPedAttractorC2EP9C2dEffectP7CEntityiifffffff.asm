.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z11Multiply3x3RK7CMatrixRK7CVector:near
extern _ZN10CPlaceable14AllocateMatrixEv:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZN7CMatrix8SetScaleEf:near
extern _ZN7CMatrixD2Ev:near
extern _ZN7CMatrixaSERKS_:near
extern _ZN7CVector12FromMultiplyERK7CMatrixRKS_:near
extern _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix:near
extern _ZTV13CPedAttractor:byte
extern _eh_handler_5edfb0:near
extern sprintf:near
public _ZN13CPedAttractorC2EP9C2dEffectP7CEntityiifffffff
public loc_5ee079
public loc_5ee0a5
public loc_5ee0b4
public loc_5ee0c2
.text segment byte public use32 'CODE'
_ZN13CPedAttractorC2EP9C2dEffectP7CEntityiifffffff:
push -1
push offset _eh_handler_5edfb0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 064h
mov eax, dword ptr [esp + 078h]
push ebx
mov ebx, dword ptr [esp + 078h]
push ebp
push esi
mov esi, ecx
push edi
xor edi, edi
mov dword ptr [esi], offset _ZTV13CPedAttractor
mov dword ptr [esi + 4], ebx
lea ebp, [esi + 8]
mov dword ptr [ebp], eax
mov dword ptr [esp + 010h], esi
mov dword ptr [esi + 010h], edi
mov dword ptr [esi + 014h], edi
mov dword ptr [esi + 018h], edi
mov dword ptr [esp + 07Ch], edi
mov dword ptr [esi + 020h], edi
mov dword ptr [esi + 024h], edi
mov dword ptr [esi + 028h], edi
mov dword ptr [esi + 030h], edi
mov dword ptr [esi + 034h], edi
mov dword ptr [esi + 038h], edi
mov ecx, dword ptr [esp + 090h]
mov edx, dword ptr [esp + 094h]
mov eax, dword ptr [esp + 098h]
mov dword ptr [esi + 03Ch], ecx
mov ecx, dword ptr [esp + 09Ch]
mov dword ptr [esi + 048h], ecx
mov ecx, dword ptr [esp + 0A8h]
mov dword ptr [esi + 040h], edx
mov edx, dword ptr [esp + 0A0h]
mov dword ptr [esi + 044h], eax
mov eax, dword ptr [esp + 0A4h]
mov dword ptr [esi + 054h], ecx
mov ecx, dword ptr [ebp]
cmp ecx, edi
mov dword ptr [esi + 04Ch], edx
mov edx, dword ptr [esp + 0ACh]
mov dword ptr [esi + 050h], eax
mov eax, dword ptr [esp + 08Ch]
mov byte ptr [esp + 07Ch], 2
mov dword ptr [esi + 058h], edx
mov dword ptr [esi + 080h], eax
je short loc_5ee079
push ebp
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_5ee079:
mov dword ptr [esp + 06Ch], edi
mov dword ptr [esp + 070h], edi
mov ebp, dword ptr [ebp]
cmp ebp, edi
mov byte ptr [esp + 07Ch], 3
je short loc_5ee0b4
cmp dword ptr [ebp + 014h], edi
jne short loc_5ee0a5
mov ecx, ebp
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov ecx, dword ptr [ebp + 014h]
push ecx
lea ecx, [ebp + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_5ee0a5:
mov ebp, dword ptr [ebp + 014h]
push ebp
lea ecx, [esp + 030h]
call near ptr _ZN7CMatrixaSERKS_
jmp short loc_5ee0c2
loc_5ee0b4:
push 03F800000h
lea ecx, [esp + 030h]
call near ptr _ZN7CMatrix8SetScaleEf
loc_5ee0c2:
push ebx
lea edx, [esp + 030h]
push edx
lea ecx, [esi + 05Ch]
call near ptr _ZN7CVector12FromMultiplyERK7CMatrixRKS_
lea eax, [ebx + 010h]
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 014h], ecx
lea ecx, [esp + 014h]
mov dword ptr [esp + 018h], edx
push ecx
lea edx, [esp + 030h]
mov dword ptr [esp + 020h], eax
push edx
lea eax, [esp + 028h]
push eax
call near ptr _Z11Multiply3x3RK7CMatrixRK7CVector
mov edx, dword ptr [eax]
lea ecx, [esi + 068h]
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx + 4], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 8], eax
add ebx, 01Ch
mov ecx, dword ptr [ebx]
mov edx, dword ptr [ebx + 4]
mov eax, dword ptr [ebx + 8]
mov dword ptr [esp + 020h], ecx
lea ecx, [esp + 020h]
mov dword ptr [esp + 024h], edx
push ecx
lea edx, [esp + 03Ch]
mov dword ptr [esp + 02Ch], eax
push edx
lea eax, [esp + 034h]
push eax
call near ptr _Z11Multiply3x3RK7CMatrixRK7CVector
mov edx, dword ptr [eax]
lea ecx, [esi + 074h]
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx + 4], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 8], eax
mov ecx, dword ptr [esi + 4]
add ecx, 038h
push ecx
lea edx, [esi + 084h]
push edx
call near ptr sprintf
add esp, 020h
lea ecx, [esp + 02Ch]
mov byte ptr [esp + 07Ch], 2
call near ptr _ZN7CMatrixD2Ev
mov ecx, dword ptr [esp + 074h]
pop edi
mov eax, esi
pop esi
pop ebp
pop ebx
mov dword ptr fs:[0], ecx
add esp, 070h
ret 02Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
