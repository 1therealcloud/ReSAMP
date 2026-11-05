.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern EmptyNodeAddress:byte
extern _ZN9CPathFind12DoPathSearchEh7CVector12CNodeAddressS0_PS1_PsiPffS2_fbS1_bb:near
public sub_452760
public loc_452776
public loc_452800
public loc_452811
public loc_452816
.text segment byte public use32 'CODE'
sub_452760:
sub esp, 024h
push esi
push edi
mov dword ptr [esp + 8], 0
lea eax, [esp + 0Ch]
mov edx, 8
loc_452776:
mov word ptr [eax], 0FFFFh
add eax, 4
dec edx
jne short loc_452776
mov eax, dword ptr ds:[EmptyNodeAddress]
push 0
push 0
push eax
push 0
push 0497423FEh
push 0
push 0497423FEh
push 0
push 8
lea edx, [esp + 02Ch]
push edx
mov edx, dword ptr [esp + 060h]
mov esi, dword ptr [edx]
lea eax, [esp + 034h]
push eax
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], esi
mov esi, dword ptr [edx + 4]
mov edx, dword ptr [edx + 8]
mov dword ptr [eax + 4], esi
mov dword ptr [eax + 8], edx
mov eax, dword ptr [esp + 074h]
mov edx, dword ptr [eax]
mov eax, dword ptr [esp + 06Ch]
mov esi, dword ptr [eax]
push edx
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], esi
mov esi, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [edx + 4], esi
mov dword ptr [edx + 8], eax
mov edx, dword ptr [esp + 078h]
push edx
call near ptr _ZN9CPathFind12DoPathSearchEh7CVector12CNodeAddressS0_PS1_PsiPffS2_fbS1_bb
movsx esi, word ptr [esp + 8]
mov eax, dword ptr [esp + 040h]
xor ecx, ecx
test esi, esi
mov dword ptr [eax], 0
jle short loc_452816
nop
loc_452800:
mov edx, dword ptr [eax]
cmp edx, 8
jge short loc_452811
mov edi, dword ptr [esp + ecx*4 + 0Ch]
mov dword ptr [eax + edx*4 + 4], edi
inc dword ptr [eax]
loc_452811:
inc ecx
cmp ecx, esi
jl short loc_452800
loc_452816:
pop edi
pop esi
add esp, 024h
ret 014h
db 090h,090h
.text ends
end
