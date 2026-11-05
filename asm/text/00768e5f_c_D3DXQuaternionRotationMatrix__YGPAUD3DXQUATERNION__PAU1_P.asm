.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern fZero:byte
extern unk_858b8c:byte
extern unk_858c84:byte
public ?c_D3DXQuaternionRotationMatrix@@YGPAUD3DXQUATERNION@@PAU1@PBUD3DXMATRIX@@@Z
public loc_768ebe
public loc_768eff
public loc_768f15
public loc_768f8d
.text segment byte public use32 'CODE'
?c_D3DXQuaternionRotationMatrix@@YGPAUD3DXQUATERNION@@PAU1@PBUD3DXMATRIX@@@Z:
push ebp
mov ebp, esp
sub esp, 01Ch
mov ecx, dword ptr [ebp + 0Ch]
fld dword ptr [ecx + 014h]
fadd dword ptr [ecx]
fadd dword ptr [ecx + 028h]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_768ebe
fadd dword ptr ds:[fOne]
mov eax, dword ptr [ebp + 8]
fsqrt
fmul dword ptr ds:[unk_858b8c]
fld st(0)
fstp dword ptr [eax + 0Ch]
fdivr dword ptr ds:[unk_858c84]
fld dword ptr [ecx + 018h]
fsub dword ptr [ecx + 024h]
fmul st(0), st(1)
fstp dword ptr [eax]
fld dword ptr [ecx + 020h]
fsub dword ptr [ecx + 8]
fmul st(0), st(1)
fstp dword ptr [eax + 4]
fld dword ptr [ecx + 4]
fsub dword ptr [ecx + 010h]
fmul st(0), st(1)
fstp dword ptr [eax + 8]
jmp near ptr loc_768f8d
loc_768ebe:
fstp st(0)
and dword ptr [ebp - 014h], 0
fld dword ptr [ecx]
push ebx
fsub dword ptr [ecx + 014h]
push esi
push edi
xor ebx, ebx
fsub dword ptr [ecx + 028h]
inc ebx
push 2
pop edx
fst dword ptr [ebp - 010h]
mov dword ptr [ebp - 01Ch], ebx
fld dword ptr [ecx + 014h]
mov dword ptr [ebp - 018h], edx
fsub dword ptr [ecx]
fsub dword ptr [ecx + 028h]
fstp dword ptr [ebp - 0Ch]
fld dword ptr [ecx + 014h]
fadd dword ptr [ecx]
fsubr dword ptr [ecx + 028h]
fstp dword ptr [ebp - 8]
fcomp dword ptr [ebp - 0Ch]
fnstsw ax
db 084h,0E3h ; test bl, ah
jne short loc_768eff
xor ebx, ebx
loc_768eff:
fld dword ptr [ebp + ebx*4 - 010h]
mov dword ptr [ebp + 0Ch], ebx
fcomp dword ptr [ebp - 8]
fnstsw ax
test ah, 1
je short loc_768f15
mov ebx, edx
mov dword ptr [ebp + 0Ch], ebx
loc_768f15:
mov edx, ebx
shl edx, 2
fld dword ptr [ebp + edx*1 - 010h]
mov edi, dword ptr [ebp + edx*1 - 01Ch]
fadd dword ptr ds:[fOne]
mov eax, dword ptr [ebp + 8]
mov esi, edi
shl esi, 2
fsqrt
add ebx, esi
mov dword ptr [ebp - 4], edi
add edi, edx
fmul dword ptr ds:[unk_858b8c]
fld st(0)
fstp dword ptr [edx + eax*1]
fdivr dword ptr ds:[unk_858c84]
fld dword ptr [ecx + ebx*4]
fadd dword ptr [ecx + edi*4]
mov ebx, dword ptr [ebp + 0Ch]
mov edi, dword ptr [ebp + esi*1 - 01Ch]
shl edi, 2
add ebx, edi
fmul st(0), st(1)
mov dword ptr [ebp + 8], edi
mov edi, dword ptr [ebp + esi*1 - 01Ch]
fstp dword ptr [esi + eax*1]
add edx, edi
fld dword ptr [ecx + ebx*4]
add esi, edi
fadd dword ptr [ecx + edx*4]
mov edx, dword ptr [ebp + 8]
mov edi, dword ptr [ebp - 4]
fmul st(0), st(1)
fstp dword ptr [edx + eax*1]
add edx, edi
fld dword ptr [ecx + esi*4]
pop edi
fsub dword ptr [ecx + edx*4]
pop esi
pop ebx
fmul st(0), st(1)
fstp dword ptr [eax + 0Ch]
loc_768f8d:
fstp st(0)
leave
ret 8
.text ends
end
