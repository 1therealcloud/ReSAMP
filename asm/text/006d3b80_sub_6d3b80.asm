.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CRopes12RegisterRopeEjj7CVectorbhbP9CPhysicali:near
extern _ZN6CRopes8FindRopeEj:near
extern _ZmlRK7CMatrixRK7CVector:near
extern __ftol2:near
extern unk_85950c:byte
extern unk_b76bc0:byte
extern unk_b76bc4:byte
extern unk_b76bd4:byte
public sub_6d3b80
public loc_6d3bb3
public loc_6d3bfd
public loc_6d3c01
public loc_6d3c67
.text segment byte public use32 'CODE'
sub_6d3b80:
sub esp, 020h
push ebx
push ebp
push esi
push edi
mov edi, ecx
mov al, byte ptr [edi + 04A8h]
shr al, 5
and al, 3
je near ptr loc_6d3c67
xor ebx, ebx
cmp al, 3
lea ebp, [edi + 01Dh]
mov dword ptr [esp + 010h], 0BE4CCCCDh
je short loc_6d3bb3
mov dword ptr [esp + 010h], 0BF19999Ah
loc_6d3bb3:
push ebp
call near ptr _ZN6CRopes8FindRopeEj
add esp, 4
test eax, eax
jl short loc_6d3bfd
mov esi, eax
imul esi, esi, 0328h
fld dword ptr [esi + unk_b76bd4]
fmul dword ptr ds:[unk_85950c]
call near ptr __ftol2
fld dword ptr [esi + unk_b76bc0]
fmul dword ptr [esi + unk_b76bd4]
mov dword ptr [esp + 014h], eax
fild dword ptr [esp + 014h]
mov ebx, eax
fmul dword ptr [esi + unk_b76bc4]
fsubp st(1), st(0)
fadd dword ptr [esp + 010h]
jmp short loc_6d3c01
loc_6d3bfd:
fld dword ptr [esp + 010h]
loc_6d3c01:
mov ecx, dword ptr [edi + 014h]
fstp dword ptr [esp + 020h]
lea eax, [esp + 018h]
push eax
push ecx
lea edx, [esp + 02Ch]
push edx
mov dword ptr [esp + 024h], 0
mov dword ptr [esp + 028h], 0
call near ptr _ZmlRK7CMatrixRK7CVector
mov ecx, dword ptr [esp + 030h]
mov edx, dword ptr [esp + 034h]
add esp, 0Ch
push 04E20h
push edi
push 1
push ebx
push 0
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 04Ch]
mov dword ptr [eax + 4], edx
xor edx, edx
mov dl, byte ptr [edi + 04A8h]
mov dword ptr [eax + 8], ecx
shr edx, 5
and edx, 3
push edx
push ebp
call near ptr _ZN6CRopes12RegisterRopeEjj7CVectorbhbP9CPhysicali
add esp, 028h
loc_6d3c67:
pop edi
pop esi
pop ebp
pop ebx
add esp, 020h
ret
db 090h
.text ends
end
