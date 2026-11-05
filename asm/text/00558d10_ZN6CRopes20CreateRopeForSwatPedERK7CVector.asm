.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CRopes12RegisterRopeEjj7CVectorbhbP9CPhysicali:near
extern unk_b781f8:byte
public _ZN6CRopes20CreateRopeForSwatPedERK7CVector
public loc_558d66
.text segment byte public use32 'CODE'
_ZN6CRopes20CreateRopeForSwatPedERK7CVector:
mov eax, dword ptr [esp + 4]
mov edx, dword ptr [eax]
push esi
mov esi, dword ptr ds:[unk_b781f8]
push 0FA0h
push 0
push 0
push 0
push 1
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
add esi, 064h
mov dword ptr [ecx + 4], edx
push 8
push esi
mov dword ptr [ecx + 8], eax
call near ptr _ZN6CRopes12RegisterRopeEjj7CVectorbhbP9CPhysicali
add esp, 028h
test eax, eax
jl short loc_558d66
mov ecx, dword ptr ds:[unk_b781f8]
inc ecx
and ecx, 0FFh
mov dword ptr ds:[unk_b781f8], ecx
mov eax, esi
pop esi
ret
loc_558d66:
or eax, 0FFFFFFFFh
pop esi
ret
db 090h,090h,090h,090h,090h
.text ends
end
