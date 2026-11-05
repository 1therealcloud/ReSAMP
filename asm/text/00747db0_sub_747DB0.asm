.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwD3D9GetCurrentD3DDevice:near
extern __ftol2:near
extern _gammaTable:byte
extern _pow:near
extern _savedGamma:byte
extern fOne:byte
extern gamma:byte
extern unk_858cb0:byte
extern unk_858cc4:byte
extern unk_859aa0:byte
extern unk_874b00:byte
extern unk_c8dcc8:byte
extern unk_c8dec8:byte
extern unk_c920c8:byte
extern unk_c9213c:byte
extern unk_c92140:byte
public _sub_747DB0
public loc_747e43
public loc_747e45
public loc_747ea8
.text segment byte public use32 'CODE'
_sub_747DB0:
push ebp
mov ebp, esp
and esp, 0FFFFFFF8h
sub esp, 0Ch
fld dword ptr [ebp + 8]
mov eax, dword ptr ds:[gamma]
test eax, eax
fmul dword ptr ds:[unk_858cb0]
push ebx
push esi
fstp dword ptr [esp + 0Ch]
push edi
je near ptr loc_747ea8
fld dword ptr [esp + 010h]
mov eax, dword ptr [esp + 010h]
fcomp dword ptr ds:[unk_c9213c]
mov dword ptr ds:[unk_c92140], eax
fnstsw ax
test ah, 044h
jnp near ptr loc_747ea8
mov ecx, dword ptr [esp + 010h]
mov dword ptr ds:[unk_c9213c], ecx
call near ptr _RwD3D9GetCurrentD3DDevice
mov ebx, eax
test ebx, ebx
je near ptr loc_747ea8
fld dword ptr ds:[fOne]
mov al, byte ptr ds:[unk_c920c8]
test al, al
fsub dword ptr [esp + 010h]
fadd dword ptr ds:[unk_858cc4]
fstp dword ptr [esp + 010h]
jne short loc_747e43
mov byte ptr ds:[unk_c920c8], 1
call near ptr _RwD3D9GetCurrentD3DDevice
mov edx, dword ptr [eax]
push offset _savedGamma
push 0
push eax
call dword ptr [edx + 058h]
loc_747e43:
xor esi, esi
loc_747e45:
fld dword ptr [esp + 010h]
sub esp, 010h
fstp qword ptr [esp + 8]
lea edi, [esi + 1]
mov dword ptr [esp + 024h], edi
fild dword ptr [esp + 024h]
fmul dword ptr ds:[unk_859aa0]
fstp qword ptr [esp]
call near ptr _pow
fmul qword ptr ds:[unk_874b00]
add esp, 010h
call near ptr __ftol2
mov word ptr [esi*2 + unk_c8dec8], ax
mov word ptr [esi*2 + unk_c8dcc8], ax
mov word ptr [esi*2 + _gammaTable], ax
mov esi, edi
cmp esi, 0100h
jl short loc_747e45
mov eax, dword ptr [ebx]
push offset _gammaTable
push 1
push 0
push ebx
call dword ptr [eax + 054h]
loc_747ea8:
pop edi
pop esi
pop ebx
mov esp, ebp
pop ebp
ret
db 090h
.text ends
end
