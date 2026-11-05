.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK7CWeapon11IsTypeMeleeEv:near
extern sub_6287a0:near
public CTaskComplexDestroyCar__m20
public loc_62da20
public loc_62da35
public loc_62da53
public loc_62da64
public loc_62da79
public loc_62da89
.text segment byte public use32 'CODE'
CTaskComplexDestroyCar__m20:
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
push edi
xor edi, edi
call dword ptr [eax + 010h]
cmp eax, 02C0h
jg short loc_62da64
je short loc_62da20
cmp eax, 0D0h
je short loc_62da79
cmp eax, 02BFh
jne near ptr loc_62da89
mov eax, dword ptr [esp + 0Ch]
movsx ecx, byte ptr [eax + 0718h]
imul ecx, ecx, 01Ch
lea ecx, [ecx + eax*1 + 05A0h]
jmp short loc_62da35
loc_62da20:
mov eax, dword ptr [esp + 0Ch]
movsx edx, byte ptr [eax + 0718h]
imul edx, edx, 01Ch
lea ecx, [edx + eax*1 + 05A0h]
loc_62da35:
call near ptr _ZNK7CWeapon11IsTypeMeleeEv
test al, al
mov ecx, esi
push 0
je short loc_62da53
push 03ECh
call near ptr sub_6287a0
mov edi, eax
pop edi
pop esi
ret 4
loc_62da53:
push 03EDh
call near ptr sub_6287a0
mov edi, eax
pop edi
pop esi
ret 4
loc_62da64:
cmp eax, 03ECh
jl short loc_62da89
cmp eax, 03EDh
jle short loc_62da79
cmp eax, 03F0h
jne short loc_62da89
loc_62da79:
push 0
push 0516h
mov ecx, esi
call near ptr sub_6287a0
mov edi, eax
loc_62da89:
mov eax, edi
pop edi
pop esi
ret 4
.text ends
end
