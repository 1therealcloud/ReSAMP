.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CCollision14TestLineSphereERK8CColLineRK10CColSphere:near
extern _ZN6CBirds13NumberOfBirdsE:byte
extern _ZN6CBirds6aBirdsE:byte
extern _ZN8CColLineC2ERK7CVectorS2_:near
extern unk_c6a8a0:byte
extern unk_c6aa48:byte
extern unk_c6aa4c:byte
extern unk_c6aa50:byte
extern unk_c6aa87:byte
public _ZN6CBirds13HandleGunShotEPK7CVectorS2_
public loc_712e54
public loc_712ec9
.text segment byte public use32 'CODE'
_ZN6CBirds13HandleGunShotEPK7CVectorS2_:
sub esp, 034h
push ebx
mov ebx, dword ptr [esp + 03Ch]
push ebp
mov ebp, dword ptr [esp + 044h]
push esi
push edi
mov edi, offset _ZN6CBirds6aBirdsE
loc_712e54:
cmp byte ptr [edi], 0
je short loc_712ec9
push ebp
push ebx
lea ecx, [esp + 02Ch]
call near ptr _ZN8CColLineC2ERK7CVectorS2_
lea esi, [edi - 03Fh]
mov eax, esi
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 010h], ecx
lea ecx, [esp + 010h]
mov dword ptr [esp + 014h], edx
push ecx
lea edx, [esp + 028h]
push edx
mov dword ptr [esp + 020h], eax
mov dword ptr [esp + 024h], 03F000000h
call near ptr _ZN10CCollision14TestLineSphereERK8CColLineRK10CColSphere
add esp, 8
test al, al
je short loc_712ec9
mov eax, dword ptr [esi]
mov ecx, dword ptr [esi + 4]
mov edx, dword ptr [esi + 8]
mov dword ptr ds:[unk_c6aa48], eax
mov eax, dword ptr ds:[_ZN6CBirds13NumberOfBirdsE]
dec eax
mov byte ptr ds:[unk_c6a8a0], 1
mov dword ptr ds:[unk_c6aa4c], ecx
mov dword ptr ds:[unk_c6aa50], edx
mov byte ptr [edi], 0
mov dword ptr ds:[_ZN6CBirds13NumberOfBirdsE], eax
loc_712ec9:
add edi, 044h
cmp edi, offset unk_c6aa87
jl short loc_712e54
pop edi
pop esi
pop ebp
pop ebx
add esp, 034h
ret
db 090h,090h,090h,090h
.text ends
end
