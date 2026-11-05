.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity11GetColModelEv:near
extern _ZN7CMatrix10SetRotateXEf:near
extern _ZN7CMatrix7RotateYEf:near
extern _ZN7CMatrixD2Ev:near
extern _ZN7CMatrixaSERKS_:near
extern _eh_handler_6b7150:near
extern fOne:byte
extern sub_411a80:near
extern unk_871290:byte
public _ZN5CBike19CalculateLeanMatrixEv
public loc_6b725f
.text segment byte public use32 'CODE'
_ZN5CBike19CalculateLeanMatrixEv:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_6b7150
push eax
mov dword ptr fs:[0], esp
sub esp, 05Ch
push esi
mov esi, ecx
mov cl, byte ptr [esi + 05C8h]
xor eax, eax
db 03Ah,0C8h ; cmp cl, al
jne near ptr loc_6b725f
push edi
mov dword ptr [esp + 05Ch], eax
mov dword ptr [esp + 060h], eax
fld dword ptr [esi + 0648h]
fabs
push ecx
fmul dword ptr ds:[unk_871290]
lea ecx, [esp + 020h]
mov dword ptr [esp + 070h], eax
fstp dword ptr [esp]
call near ptr _ZN7CMatrix10SetRotateXEf
mov eax, dword ptr [esi + 0648h]
push eax
lea ecx, [esp + 020h]
call near ptr _ZN7CMatrix7RotateYEf
mov eax, dword ptr [esi + 014h]
lea edi, [esi + 05CCh]
push eax
mov ecx, edi
call near ptr _ZN7CMatrixaSERKS_
lea ecx, [esp + 01Ch]
push ecx
mov ecx, edi
call near ptr sub_411a80
mov edx, dword ptr [esi + 0648h]
mov ecx, esi
mov dword ptr [esp + 8], edx
call near ptr _ZN7CEntity11GetColModelEv
fld dword ptr [eax + 8]
mov ecx, dword ptr [esi + 014h]
fld st(0)
fmul dword ptr [ecx + 028h]
mov dword ptr [esp + 06Ch], 0FFFFFFFFh
fld st(1)
fmul dword ptr [ecx + 024h]
fstp dword ptr [esp + 0Ch]
fxch st(1)
fmul dword ptr [ecx + 020h]
lea ecx, [esp + 01Ch]
mov byte ptr [esi + 05C8h], 1
fstp dword ptr [esp + 010h]
fld dword ptr [esp + 8]
fcos
fsubr dword ptr ds:[fOne]
fstp dword ptr [esp + 8]
fmul dword ptr [esp + 8]
fld dword ptr [esp + 0Ch]
fmul dword ptr [esp + 8]
fld dword ptr [esp + 010h]
fmul dword ptr [esp + 8]
fadd dword ptr [esi + 05FCh]
fstp dword ptr [esi + 05FCh]
fadd dword ptr [esi + 0600h]
fstp dword ptr [esi + 0600h]
fadd dword ptr [esi + 0604h]
fstp dword ptr [esi + 0604h]
call near ptr _ZN7CMatrixD2Ev
pop edi
loc_6b725f:
mov ecx, dword ptr [esp + 060h]
pop esi
mov dword ptr fs:[0], ecx
add esp, 068h
ret
db 090h
.text ends
end
