.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN5CFont11PrintStringEffPc:near
extern _ZN5CFont8SetColorE5CRGBA:near
extern _ZN5CFont8SetScaleEf:near
extern _ZN5CRGBAC2Ehhhh:near
extern __ftol2:near
extern fOne:byte
extern g_blendDist_:byte
extern unk_858c54:byte
extern unk_c17044:byte
extern unk_c17048:byte
public _ZN8CCredits15PrintCreditTextEffPtRjfb
public loc_5a8679
public loc_5a8739
public loc_5a8755
public loc_5a8790
public loc_5a8792
public loc_5a87aa
.text segment byte public use32 'CODE'
_ZN8CCredits15PrintCreditTextEffPtRjfb:
fild dword ptr ds:[unk_c17048]
push edi
mov edi, dword ptr [esp + 014h]
mov eax, dword ptr [edi]
fild dword ptr [edi]
test eax, eax
jge short loc_5a8679
fadd dword ptr ds:[unk_858c54]
loc_5a8679:
fadd st(0), st(1)
fadd dword ptr ds:[g_blendDist_]
fsub dword ptr [esp + 018h]
fst dword ptr [esp + 014h]
fcomp dword ptr ds:[g_blendDist_]
fnstsw ax
test ah, 041h
jne near ptr loc_5a8790
fld dword ptr ds:[g_blendDist_]
fsubr st(0), st(1)
fld dword ptr [esp + 014h]
fcompp
fnstsw ax
fstp st(0)
test ah, 5
jp near ptr loc_5a8792
mov ecx, dword ptr [esp + 0Ch]
mov edx, dword ptr [esp + 8]
push esi
push ecx
push edx
call near ptr _ZN5CFont8SetScaleEf
add esp, 8
push 0FFh
push 0
push 0
push 0
lea ecx, [esp + 02Ch]
call near ptr _ZN5CRGBAC2Ehhhh
mov eax, dword ptr [eax]
push eax
call near ptr _ZN5CFont8SetColorE5CRGBA
mov eax, dword ptr ds:[unk_c17044]
mov esi, dword ptr [esp + 018h]
mov ecx, dword ptr [esp + 01Ch]
cdq
add esp, 4
sub eax, edx
sar eax, 1
push esi
mov dword ptr [esp + 020h], eax
fild dword ptr [esp + 020h]
push ecx
push ecx
fstp dword ptr [esp]
call near ptr _ZN5CFont11PrintStringEffPc
mov al, byte ptr [esp + 02Ch]
add esp, 0Ch
test al, al
lea ecx, [esp + 01Ch]
je short loc_5a8739
push 0FFh
push 0FFh
push 0FFh
push 0FFh
call near ptr _ZN5CRGBAC2Ehhhh
mov edx, dword ptr [eax]
push edx
jmp short loc_5a8755
loc_5a8739:
push 0D2h
push 0D2h
push 0D2h
push 0D2h
call near ptr _ZN5CRGBAC2Ehhhh
mov eax, dword ptr [eax]
push eax
loc_5a8755:
call near ptr _ZN5CFont8SetColorE5CRGBA
fld dword ptr [esp + 01Ch]
mov eax, dword ptr ds:[unk_c17044]
fsub dword ptr ds:[fOne]
cdq
add esp, 4
sub eax, edx
push esi
sub esp, 8
sar eax, 1
dec eax
fstp dword ptr [esp + 4]
mov dword ptr [esp + 024h], eax
fild dword ptr [esp + 024h]
fstp dword ptr [esp]
call near ptr _ZN5CFont11PrintStringEffPc
add esp, 0Ch
pop esi
jmp short loc_5a8792
loc_5a8790:
fstp st(0)
loc_5a8792:
fld dword ptr [esp + 0Ch]
mov ecx, dword ptr [edi]
test ecx, ecx
fmul dword ptr ds:[g_blendDist_]
fild dword ptr [edi]
jge short loc_5a87aa
fadd dword ptr ds:[unk_858c54]
loc_5a87aa:
faddp st(1), st(0)
call near ptr __ftol2
mov dword ptr [edi], eax
pop edi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
