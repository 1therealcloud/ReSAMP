.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwV3dNormalize:near
extern _Z14RwMatrixRotateP11RwMatrixTagPK5RwV3df15RwOpCombineType:near
extern _ZN13BreakObject_c4ExitEv:near
extern _radToDeg:byte
extern g_blendDistInv_:byte
extern gravity:byte
extern sub_59de40:near
extern sub_822394:near
extern unk_858c58:byte
public _ZN13BreakObject_c6UpdateEf
public loc_59e250
public loc_59e2cf
public loc_59e2e0
public loc_59e2ea
public loc_59e2f2
public loc_59e3f0
public loc_59e3f3
public loc_59e41d
public loc_59e43e
public loc_59e444
public loc_59e463
public loc_59e46a
.text segment byte public use32 'CODE'
_ZN13BreakObject_c6UpdateEf:
push ebp
mov ebp, esp
and esp, 0FFFFFFF8h
sub esp, 034h
push ebx
push esi
mov esi, ecx
mov eax, dword ptr [esi + 4]
push edi
xor edi, edi
cmp eax, edi
mov byte ptr [esp + 013h], 1
mov dword ptr [esp + 018h], edi
jle near ptr loc_59e463
mov ebx, dword ptr [esp + 018h]
jmp short loc_59e250
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_59e250:
mov eax, dword ptr [esi + 8]
mov cl, byte ptr [eax + edi*1 + 04Ch]
add eax, edi
test cl, cl
jne near ptr loc_59e41d
fld dword ptr [ebp + 8]
fmul dword ptr ds:[gravity]
fsubr dword ptr [eax + 048h]
fstp dword ptr [eax + 048h]
mov ecx, dword ptr [esi + 8]
fld dword ptr [ebp + 8]
lea eax, [edi + ecx*1]
fmul dword ptr [eax + 040h]
fadd dword ptr [eax + 030h]
fstp dword ptr [eax + 030h]
mov edx, dword ptr [esi + 8]
fld dword ptr [ebp + 8]
lea eax, [edi + edx*1]
fmul dword ptr [eax + 044h]
fadd dword ptr [eax + 034h]
fstp dword ptr [eax + 034h]
mov eax, dword ptr [esi + 8]
fld dword ptr [ebp + 8]
add eax, edi
fmul dword ptr [eax + 048h]
fadd dword ptr [eax + 038h]
fstp dword ptr [eax + 038h]
mov eax, dword ptr [esi + 0Ch]
cmp eax, 5
jge short loc_59e2cf
mov ecx, dword ptr [esi + 8]
fld dword ptr [ebp + 8]
fmul dword ptr [edi + ecx*1 + 060h]
lea eax, [edi + ecx*1]
push 1
push ecx
lea edx, [eax + 064h]
fstp dword ptr [esp]
push edx
push eax
call near ptr _Z14RwMatrixRotateP11RwMatrixTagPK5RwV3df15RwOpCombineType
jmp near ptr loc_59e3f0
loc_59e2cf:
mov eax, dword ptr [esi + 8]
mov cl, byte ptr [eax + edi*1 + 058h]
add eax, edi
test cl, cl
jne short loc_59e2e0
mov ebx, eax
jmp short loc_59e2f2
loc_59e2e0:
cmp cl, 1
jne short loc_59e2ea
lea ebx, [eax + 010h]
jmp short loc_59e2f2
loc_59e2ea:
cmp cl, 2
jne short loc_59e2f2
lea ebx, [eax + 020h]
loc_59e2f2:
lea ecx, [esi + 014h]
mov edx, dword ptr [ecx]
mov eax, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [esp + 01Ch], edx
fld dword ptr [esp + 01Ch]
fmul dword ptr [ebx]
mov dword ptr [esp + 020h], eax
mov dword ptr [esp + 024h], ecx
sub esp, 8
fld dword ptr [esp + 028h]
fmul dword ptr [ebx + 4]
faddp st(1), st(0)
fld dword ptr [esp + 02Ch]
fmul dword ptr [ebx + 8]
faddp st(1), st(0)
fstp qword ptr [esp]
call near ptr sub_822394
fst dword ptr [esp + 01Ch]
fabs
add esp, 8
fcomp dword ptr ds:[unk_858c58]
fnstsw ax
test ah, 041h
jne near ptr loc_59e3f3
fld dword ptr [esp + 024h]
lea edx, [esp + 028h]
fmul dword ptr [ebx + 4]
push edx
lea eax, [esp + 02Ch]
push eax
fld dword ptr [esp + 028h]
fmul dword ptr [ebx + 8]
fsubp st(1), st(0)
fstp dword ptr [esp + 030h]
fld dword ptr [esp + 024h]
fmul dword ptr [ebx + 8]
fld dword ptr [esp + 02Ch]
fmul dword ptr [ebx]
fsubp st(1), st(0)
fstp dword ptr [esp + 034h]
fld dword ptr [esp + 028h]
fmul dword ptr [ebx]
fld dword ptr [esp + 024h]
fmul dword ptr [ebx + 4]
fsubp st(1), st(0)
fstp dword ptr [esp + 038h]
call near ptr _RwV3dNormalize
fstp st(0)
fld dword ptr [esp + 01Ch]
mov ecx, dword ptr [esi + 8]
fmul dword ptr ds:[_radToDeg]
lea eax, [edi + ecx*1]
lea edx, [eax + 030h]
mov ecx, dword ptr [edx]
add esp, 8
fmul dword ptr [ebp + 8]
mov dword ptr [esp + 034h], ecx
mov ecx, dword ptr [edx + 4]
fmul dword ptr ds:[g_blendDistInv_]
mov edx, dword ptr [edx + 8]
push 2
push ecx
mov dword ptr [esp + 040h], ecx
lea ecx, [esp + 030h]
fstp dword ptr [esp]
push ecx
push eax
mov dword ptr [esp + 04Ch], edx
call near ptr _Z14RwMatrixRotateP11RwMatrixTagPK5RwV3df15RwOpCombineType
mov edx, dword ptr [esi + 8]
mov ecx, dword ptr [esp + 044h]
lea eax, [edi + edx*1 + 030h]
mov edx, dword ptr [esp + 048h]
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 04Ch]
mov dword ptr [eax + 4], edx
mov dword ptr [eax + 8], ecx
loc_59e3f0:
add esp, 010h
loc_59e3f3:
mov ecx, dword ptr [esi + 8]
fld dword ptr [ecx + edi*1 + 038h]
add ecx, edi
fsub dword ptr [ecx + 05Ch]
fcomp dword ptr [esi + 010h]
fnstsw ax
test ah, 5
jp short loc_59e41d
mov edx, dword ptr [esi + 010h]
push edx
mov edx, dword ptr [ebp + 8]
lea eax, [esi + 014h]
push eax
push edx
push ecx
mov ecx, esi
call near ptr sub_59de40
loc_59e41d:
mov eax, dword ptr [esi + 8]
mov edx, dword ptr [edi + eax*1 + 070h]
lea eax, [edi + eax*1 + 070h]
dec edx
mov dword ptr [eax], edx
mov ecx, dword ptr [esi + 8]
lea eax, [edi + ecx*1 + 070h]
cmp dword ptr [eax], 0
jle short loc_59e43e
mov byte ptr [esp + 013h], 0
jmp short loc_59e444
loc_59e43e:
mov dword ptr [eax], 0
loc_59e444:
mov eax, dword ptr [esp + 018h]
mov ecx, dword ptr [esi + 4]
inc eax
add edi, 074h
cmp eax, ecx
mov dword ptr [esp + 018h], eax
jl near ptr loc_59e250
mov al, byte ptr [esp + 013h]
test al, al
je short loc_59e46a
loc_59e463:
mov ecx, esi
call near ptr _ZN13BreakObject_c4ExitEv
loc_59e46a:
mov eax, dword ptr [esi + 0Ch]
inc eax
pop edi
mov dword ptr [esi + 0Ch], eax
pop esi
pop ebx
mov esp, ebp
pop ebp
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
