.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CPedType10GetPedFlagEi:near
extern _ZNK13CAcquaintance16GetAcquaintancesEi:near
public CPedIntelligence__?ScanPedsForAction
public loc_600d10
public loc_600d48
public loc_600d56
public loc_600d59
public loc_600d94
public loc_600d9d
public loc_600da4
.text segment byte public use32 'CODE'
CPedIntelligence__?ScanPedsForAction:
push ebx
push ebp
push esi
push edi
mov edi, ecx
mov ecx, dword ptr [edi]
push 0
add ecx, 04E0h
call near ptr _ZNK13CAcquaintance16GetAcquaintancesEi
mov ebx, eax
xor ebp, ebp
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_600d10:
cmp ebp, dword ptr [edi + 0C4h]
jge near ptr loc_600d9d
mov esi, dword ptr [edi + ebp*4 + 0130h]
inc ebp
test esi, esi
je short loc_600d94
mov eax, dword ptr [esi + 0598h]
push eax
call near ptr _ZN8CPedType10GetPedFlagEi
add esp, 4
db 085h,0C3h ; test ebx, eax
je short loc_600d94
mov eax, dword ptr [esi + 014h]
test eax, eax
lea edx, [eax + 030h]
jne short loc_600d48
lea edx, [esi + 4]
loc_600d48:
mov eax, dword ptr [edi]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_600d56
lea eax, [ecx + 030h]
jmp short loc_600d59
loc_600d56:
add eax, 4
loc_600d59:
fld dword ptr [eax]
fsub dword ptr [edx]
fld dword ptr [eax + 4]
fsub dword ptr [edx + 4]
fld dword ptr [eax + 8]
fsub dword ptr [edx + 8]
fld dword ptr [edi + 0C8h]
fld st(1)
fmul st(0), st(2)
fld st(4)
fmul st(0), st(5)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld st(1)
fmul st(0), st(2)
fcompp
fstp st(0)
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 041h
fstp st(0)
je short loc_600da4
loc_600d94:
cmp ebp, 010h
jl near ptr loc_600d10
loc_600d9d:
pop edi
pop esi
pop ebp
xor al, al
pop ebx
ret
loc_600da4:
pop edi
pop esi
pop ebp
mov al, 1
pop ebx
ret
db 090h,090h,090h,090h,090h
.text ends
end
