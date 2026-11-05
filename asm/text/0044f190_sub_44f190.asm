.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_412850:near
extern unk_858c48:byte
public sub_44f190
public loc_44f1b1
public loc_44f298
public loc_44f29a
public loc_44f2ab
.text segment byte public use32 'CODE'
sub_44f190:
sub esp, 01Ch
push ebx
push esi
mov esi, dword ptr [esp + 028h]
mov al, byte ptr [esi + 018h]
push edi
xor edi, edi
test al, 0Fh
mov ebx, ecx
mov dword ptr [esp + 0Ch], 0497423FEh
jbe near ptr loc_44f2ab
loc_44f1b1:
movzx eax, word ptr [esi + 012h]
movsx ecx, word ptr [esi + 010h]
mov edx, dword ptr [ebx + eax*4 + 0A44h]
add ecx, edi
mov eax, dword ptr [edx + ecx*4]
mov dword ptr [esp + 02Ch], eax
movzx eax, ax
lea ecx, [ebx + eax*4 + 0804h]
cmp dword ptr [ecx], 0
je near ptr loc_44f29a
mov edx, dword ptr [ecx]
mov eax, dword ptr [esp + 02Ch]
movsx ecx, word ptr [esi + 8]
shr eax, 010h
imul eax, eax, 01Ch
mov dword ptr [esp + 02Ch], ecx
movsx ecx, word ptr [esi + 0Ch]
fild dword ptr [esp + 02Ch]
add eax, edx
fmul dword ptr ds:[unk_858c48]
movsx edx, word ptr [esi + 0Ah]
mov dword ptr [esp + 02Ch], edx
fstp dword ptr [esp + 01Ch]
fild dword ptr [esp + 02Ch]
mov dword ptr [esp + 02Ch], ecx
fmul dword ptr ds:[unk_858c48]
fstp dword ptr [esp + 020h]
fild dword ptr [esp + 02Ch]
fmul dword ptr ds:[unk_858c48]
fstp dword ptr [esp + 024h]
movsx edx, word ptr [eax + 0Ch]
movsx ecx, word ptr [eax + 0Ah]
mov dword ptr [esp + 02Ch], edx
movsx edx, word ptr [eax + 8]
fild dword ptr [esp + 02Ch]
mov dword ptr [esp + 02Ch], ecx
fmul dword ptr ds:[unk_858c48]
lea eax, [esp + 030h]
fild dword ptr [esp + 02Ch]
mov dword ptr [esp + 02Ch], edx
push eax
lea ecx, [esp + 014h]
fmul dword ptr ds:[unk_858c48]
push ecx
fild dword ptr [esp + 034h]
lea edx, [esp + 024h]
fmul dword ptr ds:[unk_858c48]
push edx
fstp dword ptr [esp + 01Ch]
fstp dword ptr [esp + 020h]
fstp dword ptr [esp + 024h]
call near ptr sub_412850
fld dword ptr [esp + 018h]
add esp, 0Ch
fcomp st(1)
fnstsw ax
test ah, 5
jnp short loc_44f298
fstp dword ptr [esp + 0Ch]
jmp short loc_44f29a
loc_44f298:
fstp st(0)
loc_44f29a:
xor eax, eax
mov al, byte ptr [esi + 018h]
inc edi
and eax, 0Fh
cmp edi, eax
jl near ptr loc_44f1b1
loc_44f2ab:
fld dword ptr [esp + 0Ch]
pop edi
fsqrt
pop esi
pop ebx
add esp, 01Ch
ret 010h
db 090h,090h,090h,090h,090h,090h
.text ends
end
