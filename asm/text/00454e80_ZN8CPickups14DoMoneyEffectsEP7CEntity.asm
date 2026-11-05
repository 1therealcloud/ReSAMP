.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CPlaceable14AllocateMatrixEv:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix:near
extern unk_858c54:byte
extern unk_859b0c:byte
public _ZN8CPickups14DoMoneyEffectsEP7CEntity
public loc_454ea1
public loc_454ed5
public loc_454ef6
public loc_454f18
public loc_454f36
public loc_454f5c
public loc_454f7e
public loc_454f9c
public loc_454fba
public loc_454fe8
.text segment byte public use32 'CODE'
_ZN8CPickups14DoMoneyEffectsEP7CEntity:
sub esp, 8
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
and eax, 07FFh
test eax, eax
push esi
mov dword ptr [esp + 8], eax
fild dword ptr [esp + 8]
push edi
jge short loc_454ea1
fadd dword ptr ds:[unk_858c54]
loc_454ea1:
fmul dword ptr ds:[unk_859b0c]
mov esi, dword ptr [esp + 014h]
mov eax, dword ptr [esi + 014h]
xor edi, edi
cmp eax, edi
fld st(0)
fcos
fstp dword ptr [esp + 0Ch]
fsin
fstp dword ptr [esp + 8]
jne short loc_454ed5
mov ecx, esi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov ecx, dword ptr [esi + 014h]
push ecx
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_454ed5:
mov eax, dword ptr [esp + 0Ch]
mov edx, dword ptr [esi + 014h]
mov dword ptr [edx], eax
cmp dword ptr [esi + 014h], edi
jne short loc_454ef6
mov ecx, esi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov ecx, dword ptr [esi + 014h]
push ecx
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_454ef6:
mov eax, dword ptr [esp + 8]
mov edx, dword ptr [esi + 014h]
mov dword ptr [edx + 4], eax
cmp dword ptr [esi + 014h], edi
jne short loc_454f18
mov ecx, esi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov ecx, dword ptr [esi + 014h]
push ecx
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_454f18:
mov edx, dword ptr [esi + 014h]
mov dword ptr [edx + 8], edi
cmp dword ptr [esi + 014h], edi
jne short loc_454f36
mov ecx, esi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov eax, dword ptr [esi + 014h]
push eax
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_454f36:
fld dword ptr [esp + 8]
mov ecx, dword ptr [esi + 014h]
fchs
fstp dword ptr [ecx + 010h]
mov eax, dword ptr [esi + 014h]
cmp eax, edi
jne short loc_454f5c
mov ecx, esi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov edx, dword ptr [esi + 014h]
push edx
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_454f5c:
mov eax, dword ptr [esi + 014h]
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr [eax + 014h], ecx
cmp dword ptr [esi + 014h], edi
jne short loc_454f7e
mov ecx, esi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov edx, dword ptr [esi + 014h]
push edx
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_454f7e:
mov eax, dword ptr [esi + 014h]
mov dword ptr [eax + 018h], edi
cmp dword ptr [esi + 014h], edi
jne short loc_454f9c
mov ecx, esi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov ecx, dword ptr [esi + 014h]
push ecx
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_454f9c:
mov edx, dword ptr [esi + 014h]
mov dword ptr [edx + 020h], edi
cmp dword ptr [esi + 014h], edi
jne short loc_454fba
mov ecx, esi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov eax, dword ptr [esi + 014h]
push eax
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_454fba:
mov ecx, dword ptr [esi + 014h]
mov dword ptr [ecx + 024h], edi
cmp dword ptr [esi + 014h], edi
jne short loc_454fe8
mov ecx, esi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov edx, dword ptr [esi + 014h]
push edx
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
mov eax, dword ptr [esi + 014h]
pop edi
mov dword ptr [eax + 028h], 03F800000h
pop esi
add esp, 8
ret
loc_454fe8:
mov ecx, dword ptr [esi + 014h]
pop edi
mov dword ptr [ecx + 028h], 03F800000h
pop esi
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
