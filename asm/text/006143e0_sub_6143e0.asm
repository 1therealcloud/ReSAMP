.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CPools11ms_pPedPoolE:byte
extern unk_86d270:byte
public sub_6143e0
public loc_614410
public loc_614439
public loc_61443c
public loc_61447b
public loc_614482
.text segment byte public use32 'CODE'
sub_6143e0:
push ecx
fld dword ptr ds:[unk_86d270]
push ebx
mov ebx, dword ptr ds:[_ZN6CPools11ms_pPedPoolE]
mov ecx, dword ptr [ebx + 8]
test ecx, ecx
je near ptr loc_614482
push ebp
mov ebp, dword ptr [esp + 010h]
push esi
mov esi, ecx
push edi
imul esi, esi, 07C4h
mov edi, dword ptr [ebx + 4]
jmp short loc_614410
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_614410:
mov al, byte ptr [edi + ecx*1 - 1]
dec ecx
sub esi, 07C4h
test al, al
js short loc_61447b
mov eax, dword ptr [ebx]
add eax, esi
je short loc_61447b
cmp dword ptr [eax + 0598h], ebp
jne short loc_61447b
mov edx, dword ptr [eax + 014h]
test edx, edx
je short loc_614439
lea eax, [edx + 030h]
jmp short loc_61443c
loc_614439:
add eax, 4
loc_61443c:
fld dword ptr [esp + 01Ch]
fsub dword ptr [eax]
fld dword ptr [esp + 020h]
fsub dword ptr [eax + 4]
fld dword ptr [esp + 024h]
fsub dword ptr [eax + 8]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fsqrt
fstp st(3)
fstp st(0)
fstp st(0)
fst dword ptr [esp + 010h]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_61447b
fstp st(0)
fld dword ptr [esp + 010h]
loc_61447b:
test ecx, ecx
jne short loc_614410
pop edi
pop esi
pop ebp
loc_614482:
pop ebx
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
