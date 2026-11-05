.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RpD3D9GeometryGetUsageFlags:near
extern _RwD3D9GetRenderState:near
extern _RwEngineInstance:byte
extern _Z13RwFrameGetLTMP7RwFrame:near
extern fZero:byte
public __rxD3D9VertexShaderDefaultBeginCallBack
public loc_760e41
public loc_760e5d
public loc_760e8f
public loc_760f4e
public loc_760f52
public loc_760f59
public loc_760f77
public loc_760f87
public loc_760f8f
public loc_760f97
public loc_760f99
public loc_760f9f
public loc_760fe1
public loc_760fee
public loc_760ffa
.text segment byte public use32 'CODE'
__rxD3D9VertexShaderDefaultBeginCallBack:
push ecx
mov ecx, dword ptr [esp + 0Ch]
push esi
mov esi, dword ptr [esp + 014h]
mov eax, 1
cmp ecx, eax
mov dword ptr [esi], 0
jne near ptr loc_760f59
push ebx
push edi
mov edi, dword ptr [esp + 014h]
mov ecx, dword ptr [edi + 018h]
mov edx, dword ptr [ecx + 018h]
mov ebx, dword ptr [ecx + 8]
cmp edx, eax
je short loc_760e41
mov ax, word ptr [edi + 050h]
cmp ax, word ptr [edi + 052h]
je short loc_760e41
fld dword ptr [edi + 05Ch]
fmul dword ptr [edi + 058h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jnp short loc_760e41
or byte ptr [esi + 2], 1
loc_760e41:
mov al, byte ptr [ecx + 01Ch]
mov dl, byte ptr [esi + 1]
shl al, 4
xor dl, al
and dl, 0Fh
xor dl, al
test bl, 8
mov byte ptr [esi + 1], dl
je short loc_760e5d
or byte ptr [esi + 2], 010h
loc_760e5d:
test bl, 010h
je near ptr loc_760f52
push ecx
call near ptr _RpD3D9GeometryGetUsageFlags
mov cl, byte ptr [esi + 2]
add esp, 4
or cl, 020h
test eax, 0FFFh
mov byte ptr [esi + 2], cl
je short loc_760e8f
or cl, 040h
pop edi
test bl, 040h
mov byte ptr [esi + 2], cl
pop ebx
jmp near ptr loc_760f99
loc_760e8f:
mov eax, dword ptr [edi + 4]
push eax
call near ptr _Z13RwFrameGetLTMP7RwFrame
mov ecx, dword ptr [eax + 0Ch]
add esp, 4
test ecx, 020001h
jne near ptr loc_760f52
fld dword ptr [eax + 4]
fld dword ptr [eax]
fld dword ptr [eax + 8]
fld st(1)
fmul st(0), st(2)
fld st(3)
fmul st(0), st(4)
mov dword ptr [esp + 018h], 03F8CCCCDh
mov dword ptr [esp + 014h], 03F666666h
faddp st(1), st(0)
mov ecx, dword ptr [esp + 018h]
fld st(1)
fmul st(0), st(2)
faddp st(1), st(0)
fstp dword ptr [esp + 01Ch]
mov edx, dword ptr [esp + 01Ch]
fstp st(0)
fstp st(0)
cmp edx, ecx
fstp st(0)
jg short loc_760f4e
mov edi, dword ptr [esp + 014h]
cmp edx, edi
jl short loc_760f4e
fld dword ptr [eax + 014h]
fld dword ptr [eax + 010h]
fld dword ptr [eax + 018h]
fld st(1)
fmul st(0), st(2)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld st(1)
fmul st(0), st(2)
faddp st(1), st(0)
fstp dword ptr [esp + 01Ch]
mov edx, dword ptr [esp + 01Ch]
fstp st(0)
fstp st(0)
cmp edx, ecx
fstp st(0)
jg short loc_760f4e
cmp edx, edi
jl short loc_760f4e
fld dword ptr [eax + 024h]
fld dword ptr [eax + 020h]
fld dword ptr [eax + 028h]
fld st(1)
fmul st(0), st(2)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld st(1)
fmul st(0), st(2)
faddp st(1), st(0)
fstp dword ptr [esp + 01Ch]
mov eax, dword ptr [esp + 01Ch]
fstp st(0)
fstp st(0)
cmp eax, ecx
fstp st(0)
jg short loc_760f4e
cmp eax, edi
jge short loc_760f52
loc_760f4e:
or byte ptr [esi + 2], 040h
loc_760f52:
test bl, 040h
pop edi
pop ebx
jmp short loc_760f99
loc_760f59:
mov ecx, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr [ecx + 4]
mov eax, dword ptr [edx + 8]
test al, al
jns short loc_760f77
mov cl, byte ptr [esi + 1]
and cl, 0Fh
or cl, 020h
mov byte ptr [esi + 1], cl
jmp short loc_760f87
loc_760f77:
test al, 4
je short loc_760f87
mov dl, byte ptr [esi + 1]
and dl, 0Fh
or dl, 010h
mov byte ptr [esi + 1], dl
loc_760f87:
test al, 8
je short loc_760f8f
or byte ptr [esi + 2], 010h
loc_760f8f:
test al, 010h
je short loc_760f97
or byte ptr [esi + 2], 020h
loc_760f97:
test al, 040h
loc_760f99:
je short loc_760f9f
or byte ptr [esi + 2], 080h
loc_760f9f:
lea eax, [esp + 4]
push eax
push 01Ch
call near ptr _RwD3D9GetRenderState
mov eax, dword ptr [esp + 0Ch]
add esp, 8
test eax, eax
je short loc_760ffa
mov edx, dword ptr ds:[_RwEngineInstance]
lea ecx, [esp + 014h]
push ecx
push 010h
call dword ptr [edx + 024h]
mov eax, dword ptr [esp + 01Ch]
add esp, 8
dec eax
je short loc_760fee
dec eax
je short loc_760fe1
dec eax
jne short loc_760ffa
mov al, byte ptr [esi + 3]
or al, 3
mov byte ptr [esi + 3], al
pop esi
pop ecx
ret
loc_760fe1:
mov al, byte ptr [esi + 3]
and al, 0FEh
or al, 2
mov byte ptr [esi + 3], al
pop esi
pop ecx
ret
loc_760fee:
mov cl, byte ptr [esi + 3]
and cl, 0FDh
or cl, 1
mov byte ptr [esi + 3], cl
loc_760ffa:
pop esi
pop ecx
ret
db 090h,090h,090h
.text ends
end
