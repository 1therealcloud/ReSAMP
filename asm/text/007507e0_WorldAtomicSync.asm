.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RpAtomicGetWorldBoundingSphere:near
extern _RwEngineInstance:byte
extern unk_c9259c:byte
extern unk_c925a8:byte
public _WorldAtomicSync
public loc_750820
public loc_75086c
public loc_750870
public loc_7508f0
public loc_75093b
public loc_750940
public loc_750946
public loc_750951
public loc_750980
public loc_750995
.text segment byte public use32 'CODE'
_WorldAtomicSync:
mov eax, dword ptr ds:[unk_c925a8]
sub esp, 011Ch
push ebp
mov ebp, dword ptr [esp + 0124h]
push esi
push ebp
lea esi, [eax + ebp*1]
call dword ptr [esi + 4]
add esp, 4
test eax, eax
je near ptr loc_750995
mov esi, dword ptr [esi]
test esi, esi
mov dword ptr [esp + 020h], esi
je near ptr loc_750946
mov esi, dword ptr [ebp + 064h]
push ebx
push edi
lea edi, [ebp + 064h]
cmp esi, edi
je short loc_750870
loc_750820:
mov ecx, dword ptr [esi - 4]
lea eax, [esi - 0Ch]
mov esi, dword ptr [esi]
test ecx, ecx
je short loc_75086c
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_75086c
mov ecx, dword ptr [eax + 010h]
mov edx, dword ptr [eax + 0Ch]
push eax
mov dword ptr [ecx], edx
mov ecx, dword ptr [eax + 0Ch]
mov edx, dword ptr [eax + 010h]
mov dword ptr [ecx + 4], edx
mov ecx, dword ptr [eax + 4]
mov edx, dword ptr [eax]
mov dword ptr [ecx], edx
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx + 4], edx
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c9259c]
mov edx, dword ptr [ecx + eax*1]
push edx
call dword ptr [eax + 0148h]
add esp, 8
loc_75086c:
cmp esi, edi
jne short loc_750820
loc_750870:
push ebp
xor ebx, ebx
call near ptr _RpAtomicGetWorldBoundingSphere
mov ecx, eax
add esp, 4
mov edx, dword ptr [ecx]
mov dword ptr [esp + 01Ch], edx
fld dword ptr [esp + 01Ch]
fsub dword ptr [eax + 0Ch]
mov edx, dword ptr [ecx + 4]
mov dword ptr [esp + 020h], edx
mov edx, eax
mov ecx, dword ptr [ecx + 8]
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 020h]
fsub dword ptr [eax + 0Ch]
mov dword ptr [esp + 024h], ecx
mov ecx, dword ptr [edx]
mov dword ptr [esp + 010h], ecx
mov ecx, dword ptr [edx + 4]
fstp dword ptr [esp + 020h]
fld dword ptr [esp + 024h]
fsub dword ptr [eax + 0Ch]
mov edx, dword ptr [edx + 8]
mov dword ptr [esp + 014h], ecx
mov dword ptr [esp + 018h], edx
fstp dword ptr [esp + 024h]
fld dword ptr [esp + 010h]
fadd dword ptr [eax + 0Ch]
fstp dword ptr [esp + 010h]
fld dword ptr [esp + 014h]
fadd dword ptr [eax + 0Ch]
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 018h]
fadd dword ptr [eax + 0Ch]
mov eax, dword ptr [esp + 028h]
mov esi, dword ptr [eax + 01Ch]
fstp dword ptr [esp + 018h]
loc_7508f0:
mov ecx, dword ptr [esi]
test ecx, ecx
jge short loc_750951
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c9259c]
push 030507h
mov edx, dword ptr [ecx + eax*1]
push edx
call dword ptr [eax + 0144h]
lea ecx, [esi + 038h]
mov dword ptr [eax + 014h], esi
mov dword ptr [eax + 8], ebp
add esp, 8
mov edx, dword ptr [ecx]
mov dword ptr [eax + 4], ecx
mov dword ptr [eax], edx
mov edx, dword ptr [ecx]
mov dword ptr [edx + 4], eax
mov dword ptr [ecx], eax
mov edx, dword ptr [edi]
lea ecx, [eax + 0Ch]
mov dword ptr [eax + 010h], edi
mov dword ptr [ecx], edx
mov eax, dword ptr [edi]
mov dword ptr [eax + 4], ecx
mov dword ptr [edi], ecx
loc_75093b:
mov esi, dword ptr [esp + ebx*4 + 02Ch]
dec ebx
loc_750940:
test ebx, ebx
jge short loc_7508f0
pop edi
pop ebx
loc_750946:
mov eax, ebp
pop esi
pop ebp
add esp, 011Ch
ret
loc_750951:
fld dword ptr [esp + ecx*1 + 01Ch]
fcomp dword ptr [esi + 010h]
mov edx, esi
fnstsw ax
test ah, 5
jp short loc_750980
mov ecx, dword ptr [edx]
mov esi, dword ptr [esi + 8]
fld dword ptr [esp + ecx*1 + 010h]
fcomp dword ptr [edx + 014h]
fnstsw ax
and eax, 04100h
jne short loc_750940
mov edx, dword ptr [edx + 0Ch]
inc ebx
mov dword ptr [esp + ebx*4 + 02Ch], edx
jmp short loc_750940
loc_750980:
fld dword ptr [esp + ecx*1 + 010h]
fcomp dword ptr [esi + 014h]
fnstsw ax
and eax, 04100h
jne short loc_75093b
mov esi, dword ptr [esi + 0Ch]
jmp short loc_750940
loc_750995:
pop esi
xor eax, eax
pop ebp
add esp, 011Ch
ret
.text ends
end
