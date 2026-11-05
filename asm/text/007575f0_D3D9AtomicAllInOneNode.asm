.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwD3D9GetRenderState:near
extern _RwD3D9SetRenderState:near
extern _RwD3D9SetTransformWorld:near
extern _RwEngineInstance:byte
extern _RwResourcesFreeResEntry:near
extern _Z13RwFrameGetLTMP7RwFrame:near
extern __rxD3D9Instance:near
extern unk_c9bc58:byte
public _D3D9AtomicAllInOneNode
public loc_75763f
public loc_757642
public loc_75765c
public loc_757675
public loc_757681
public loc_7576aa
public loc_7576b8
public loc_75771c
public loc_757721
public loc_75774c
public loc_757754
public loc_757757
public loc_757772
public loc_757852
public loc_757856
public loc_757858
public loc_75787a
.text segment byte public use32 'CODE'
_D3D9AtomicAllInOneNode:
mov eax, dword ptr [esp + 8]
sub esp, 0Ch
mov ecx, dword ptr [esp + 010h]
push ebx
mov ebx, dword ptr [eax]
push ebp
push esi
mov ebp, dword ptr [ecx + 014h]
push edi
mov edi, dword ptr [ebx + 018h]
mov eax, dword ptr [edi + 014h]
test eax, eax
jle near ptr loc_75787a
mov ecx, dword ptr [edi + 054h]
cmp word ptr [ecx + 4], 0
jbe near ptr loc_75787a
mov eax, dword ptr [edi + 8]
test eax, 01000000h
mov dword ptr [esp + 020h], eax
jne near ptr loc_757754
mov eax, dword ptr [edi + 018h]
cmp eax, 1
je short loc_75763f
mov esi, dword ptr [ebx + 014h]
jmp short loc_757642
loc_75763f:
mov esi, dword ptr [edi + 058h]
loc_757642:
test esi, esi
je short loc_75765c
xor edx, edx
mov dx, word ptr [ecx + 6]
mov ecx, dword ptr [esi + 018h]
cmp ecx, edx
je short loc_757675
push esi
call near ptr _RwResourcesFreeResEntry
add esp, 4
loc_75765c:
mov eax, dword ptr [edi + 018h]
mov edx, dword ptr [edi + 054h]
cmp eax, 1
je near ptr loc_75771c
mov eax, ebx
lea ecx, [ebx + 014h]
jmp near ptr loc_757721
loc_757675:
cmp word ptr [edi + 0Ch], 0
jne short loc_757681
cmp eax, 1
je short loc_7576b8
loc_757681:
mov eax, dword ptr [ebp + 4]
test eax, eax
je short loc_7576aa
mov ecx, dword ptr [ebp]
push ecx
push esi
push ebx
call eax
add esp, 0Ch
test eax, eax
jne short loc_7576aa
push esi
call near ptr _RwResourcesFreeResEntry
add esp, 4
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 0Ch
ret
loc_7576aa:
mov eax, dword ptr [ebx + 04Ch]
and al, 0FEh
mov dword ptr [ebx + 04Ch], eax
mov word ptr [edi + 0Ch], 0
loc_7576b8:
mov eax, dword ptr [esi]
test eax, eax
je near ptr loc_757757
mov edx, dword ptr [esi + 4]
mov dword ptr [edx], eax
mov eax, dword ptr [esi]
mov ecx, dword ptr [esi + 4]
mov dword ptr [eax + 4], ecx
mov edx, dword ptr ds:[unk_c9bc58]
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr [edx + eax*1 + 024h]
mov edx, dword ptr [ecx]
mov dword ptr [esi], edx
mov eax, dword ptr ds:[unk_c9bc58]
mov ecx, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr [eax + ecx*1 + 024h]
mov dword ptr [esi + 4], edx
mov eax, dword ptr ds:[unk_c9bc58]
mov ecx, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr [eax + ecx*1 + 024h]
mov eax, dword ptr [edx]
mov dword ptr [eax + 4], esi
mov ecx, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr ds:[unk_c9bc58]
mov eax, dword ptr [edx + ecx*1 + 024h]
mov dword ptr [eax], esi
jmp short loc_757757
loc_75771c:
mov eax, edi
lea ecx, [edi + 058h]
loc_757721:
mov esi, dword ptr [esp + 020h]
shr esi, 019h
and esi, 1
push esi
mov esi, dword ptr [ebp]
push esi
push edx
push ecx
push 1
push eax
push ebx
call near ptr __rxD3D9Instance
mov esi, eax
add esp, 01Ch
test esi, esi
jne short loc_75774c
pop edi
pop esi
pop ebp
pop ebx
add esp, 0Ch
ret
loc_75774c:
mov word ptr [edi + 0Ch], 0
jmp short loc_757757
loc_757754:
mov esi, dword ptr [edi + 058h]
loc_757757:
test dword ptr [esp + 020h], 02000000h
jne near ptr loc_75787a
mov eax, dword ptr [ebp + 8]
test eax, eax
je short loc_757772
push ebx
call eax
add esp, 4
loc_757772:
mov ecx, dword ptr [ebx + 4]
push ecx
call near ptr _Z13RwFrameGetLTMP7RwFrame
mov edi, eax
push edi
call near ptr _RwD3D9SetTransformWorld
lea edx, [esp + 018h]
push edx
push 089h
call near ptr _RwD3D9GetRenderState
mov eax, dword ptr [esp + 020h]
add esp, 010h
test eax, eax
je near ptr loc_757856
test dword ptr [edi + 0Ch], 020001h
jne near ptr loc_757856
fld dword ptr [edi + 4]
fld dword ptr [edi]
fld dword ptr [edi + 8]
fld st(1)
fmul st(0), st(2)
fld st(3)
fmul st(0), st(4)
mov dword ptr [esp + 014h], 03F8CCCCDh
mov dword ptr [esp + 018h], 03F666666h
faddp st(1), st(0)
mov eax, dword ptr [esp + 014h]
fld st(1)
fmul st(0), st(2)
faddp st(1), st(0)
fstp dword ptr [esp + 024h]
mov ecx, dword ptr [esp + 024h]
fstp st(0)
fstp st(0)
cmp ecx, eax
fstp st(0)
jg short loc_757852
mov edx, dword ptr [esp + 018h]
cmp ecx, edx
jl short loc_757852
fld dword ptr [edi + 014h]
fld dword ptr [edi + 010h]
fld dword ptr [edi + 018h]
fld st(1)
fmul st(0), st(2)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld st(1)
fmul st(0), st(2)
faddp st(1), st(0)
fstp dword ptr [esp + 024h]
mov ecx, dword ptr [esp + 024h]
fstp st(0)
fstp st(0)
cmp ecx, eax
fstp st(0)
jg short loc_757852
cmp ecx, edx
jl short loc_757852
fld dword ptr [edi + 024h]
fld dword ptr [edi + 020h]
fld dword ptr [edi + 028h]
fld st(1)
fmul st(0), st(2)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld st(1)
fmul st(0), st(2)
faddp st(1), st(0)
fstp dword ptr [esp + 024h]
mov ecx, dword ptr [esp + 024h]
fstp st(0)
fstp st(0)
cmp ecx, eax
fstp st(0)
jg short loc_757852
cmp ecx, edx
jge short loc_757856
loc_757852:
push 1
jmp short loc_757858
loc_757856:
push 0
loc_757858:
push 08Fh
call near ptr _RwD3D9SetRenderState
mov eax, dword ptr [ebp + 0Ch]
add esp, 8
test eax, eax
je short loc_75787a
mov ecx, dword ptr [esp + 020h]
push ecx
push 1
push ebx
push esi
call eax
add esp, 010h
loc_75787a:
pop edi
pop esi
pop ebp
mov eax, 1
pop ebx
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
