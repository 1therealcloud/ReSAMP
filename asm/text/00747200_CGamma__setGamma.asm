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
extern unk_858cb0:byte
extern unk_858cc4:byte
extern unk_859aa0:byte
extern unk_874b00:byte
extern unk_c8dcc8:byte
extern unk_c8dec8:byte
extern unk_c920c8:byte
public _CGamma__setGamma
public loc_74723d
public loc_747248
public loc_74728c
public loc_747290
public loc_7472f3
.text segment byte public use32 'CODE'
_CGamma__setGamma:
push ebp
mov ebp, esp
and esp, 0FFFFFFF8h
sub esp, 0Ch
fld dword ptr [ebp + 8]
mov eax, dword ptr [ecx]
test eax, eax
fmul dword ptr ds:[unk_858cb0]
push ebx
push esi
fstp dword ptr [ebp + 8]
push edi
je near ptr loc_7472f3
fld dword ptr [ebp + 8]
mov eax, dword ptr [ebp + 8]
fcomp dword ptr [ecx + 8]
mov dword ptr [ecx + 0Ch], eax
fnstsw ax
test ah, 044h
jnp short loc_74723d
mov edx, dword ptr [ebp + 8]
mov dword ptr [ecx + 8], edx
jmp short loc_747248
loc_74723d:
mov al, byte ptr [ebp + 0Ch]
test al, al
je near ptr loc_7472f3
loc_747248:
call near ptr _RwD3D9GetCurrentD3DDevice
mov ebx, eax
test ebx, ebx
je near ptr loc_7472f3
fld dword ptr ds:[fOne]
mov al, byte ptr ds:[unk_c920c8]
test al, al
fsub dword ptr [ebp + 8]
fadd dword ptr ds:[unk_858cc4]
fstp dword ptr [esp + 010h]
jne short loc_74728c
mov byte ptr ds:[unk_c920c8], 1
call near ptr _RwD3D9GetCurrentD3DDevice
mov ecx, dword ptr [eax]
push offset _savedGamma
push 0
push eax
call dword ptr [ecx + 058h]
loc_74728c:
xor esi, esi
mov edi, edi
loc_747290:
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
jl short loc_747290
mov edx, dword ptr [ebx]
push offset _gammaTable
push 1
push 0
push ebx
call dword ptr [edx + 054h]
loc_7472f3:
pop edi
pop esi
pop ebx
mov esp, ebp
pop ebp
ret 8
db 090h,090h,090h,090h
.text ends
end
