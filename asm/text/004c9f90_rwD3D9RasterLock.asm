.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __RwD3D9RasterExtOffset:byte
extern __RwD3DDevice:byte
extern unk_c97c30:byte
public __rwD3D9RasterLock
public loc_4c9fa6
public loc_4c9fb3
public loc_4c9fe2
public loc_4c9ffe
public loc_4ca027
public loc_4ca02b
public loc_4ca04c
public loc_4ca082
public loc_4ca095
public loc_4ca0aa
public loc_4ca0e6
public loc_4ca0f2
public loc_4ca151
public loc_4ca16a
public loc_4ca173
public loc_4ca187
public loc_4ca195
public loc_4ca1cd
public loc_4ca1e1
public loc_4ca1ef
public loc_4ca1f7
public loc_4ca20c
public loc_4ca214
public loc_4ca240
public loc_4ca24b
public loc_4ca26e
public loc_4ca278
.text segment byte public use32 'CODE'
__rwD3D9RasterLock:
sub esp, 044h
push esi
mov esi, dword ptr [esp + 050h]
mov eax, dword ptr [esi + 4]
test eax, eax
je short loc_4c9fa6
xor eax, eax
pop esi
add esp, 044h
ret
loc_4c9fa6:
mov eax, dword ptr ds:[__RwD3D9RasterExtOffset]
mov ecx, dword ptr [esi]
push ebx
push ebp
push edi
lea ebx, [eax + esi*1]
loc_4c9fb3:
mov ebp, ecx
mov ecx, dword ptr [ebp]
cmp ebp, ecx
jne short loc_4c9fb3
mov edx, dword ptr [esp + 060h]
mov ecx, edx
sar ecx, 8
and edx, 1
mov byte ptr [esp + 013h], cl
mov dword ptr [esp + 014h], 0800h
mov dword ptr [esp + 01Ch], edx
jne short loc_4c9fe2
mov dword ptr [esp + 014h], 08810h
loc_4c9fe2:
xor edx, edx
mov dl, byte ptr [esi + 020h]
mov byte ptr [esp + 05Ch], dl
and edx, 7
cmp edx, 5
db 0Fh,087h,077h,02h,00h,00h ; ja 0x4ca26e
db 0FFh,024h,095h ; jmp dword ptr [edx*4 + 0x4ca278]
dd offset loc_4ca278
loc_4c9ffe:
mov dl, byte ptr [eax + ebp*1 + 9]
mov eax, dword ptr [eax + ebp*1]
movzx ecx, cl
lea edi, [ebx + 0Ch]
push edi
mov byte ptr [esp + 060h], dl
test dl, 0Fh
mov edx, dword ptr [eax]
push ecx
je short loc_4ca027
movzx ecx, byte ptr [esp + 064h]
shr ecx, 4
push ecx
push eax
call dword ptr [edx + 048h]
jmp short loc_4ca02b
loc_4ca027:
push eax
call dword ptr [edx + 048h]
loc_4ca02b:
test eax, eax
jl near ptr loc_4ca26e
cmp ebp, esi
mov edi, dword ptr [edi]
jne short loc_4ca04c
mov eax, dword ptr [esp + 014h]
mov edx, dword ptr [edi]
push eax
push 0
lea ecx, [ebx + 010h]
push ecx
push edi
call dword ptr [edx + 034h]
jmp short loc_4ca082
loc_4ca04c:
movsx eax, word ptr [esi + 01Ch]
movsx ecx, word ptr [esi + 01Eh]
mov edx, dword ptr [esi + 0Ch]
add edx, eax
mov dword ptr [esp + 024h], eax
mov eax, dword ptr [esi + 010h]
mov dword ptr [esp + 02Ch], edx
mov edx, dword ptr [esp + 014h]
add eax, ecx
push edx
mov dword ptr [esp + 034h], eax
lea eax, [esp + 028h]
push eax
lea edx, [ebx + 010h]
push edx
mov dword ptr [esp + 034h], ecx
mov ecx, dword ptr [edi]
push edi
call dword ptr [ecx + 034h]
loc_4ca082:
test eax, eax
jl near ptr loc_4ca26e
test byte ptr [esp + 060h], 2
je short loc_4ca095
or byte ptr [esi + 022h], 2
loc_4ca095:
mov eax, dword ptr [esp + 01Ch]
test eax, eax
je near ptr loc_4ca214
or byte ptr [esi + 022h], 4
jmp near ptr loc_4ca214
loc_4ca0aa:
mov dl, byte ptr [esp + 05Ch]
and dl, 7
cmp dl, 5
jne near ptr loc_4ca173
mov dl, byte ptr [eax + ebp*1 + 9]
mov eax, dword ptr [eax + ebp*1]
movzx ecx, cl
lea edi, [esp + 05Ch]
push edi
mov byte ptr [esp + 060h], dl
test dl, 0Fh
mov edx, dword ptr [eax]
push ecx
je near ptr loc_4ca16a
movzx ecx, byte ptr [esp + 064h]
shr ecx, 4
push ecx
push eax
call dword ptr [edx + 048h]
loc_4ca0e6:
test eax, eax
jl near ptr loc_4ca26e
mov eax, dword ptr [esp + 05Ch]
loc_4ca0f2:
mov edx, dword ptr [eax]
lea ecx, [esp + 034h]
push ecx
push eax
call dword ptr [edx + 030h]
mov ecx, dword ptr [esp + 034h]
mov eax, dword ptr ds:[__RwD3DDevice]
mov edx, dword ptr [eax]
push 0
lea edi, [ebx + 0Ch]
push edi
push 2
push ecx
mov ecx, dword ptr [esp + 060h]
push ecx
mov ecx, dword ptr [esp + 060h]
push ecx
push eax
call dword ptr [edx + 090h]
test eax, eax
mov dword ptr [esp + 018h], eax
jl near ptr loc_4ca1f7
mov eax, dword ptr [esp + 060h]
and eax, 2
mov dword ptr [esp + 020h], eax
je short loc_4ca151
mov ecx, dword ptr [edi]
mov eax, dword ptr ds:[__RwD3DDevice]
mov edx, dword ptr [eax]
push ecx
mov ecx, dword ptr [esp + 060h]
push ecx
push eax
call dword ptr [edx + 080h]
loc_4ca151:
cmp ebp, esi
jne short loc_4ca195
mov ecx, dword ptr [esp + 014h]
mov eax, dword ptr [edi]
mov edx, dword ptr [eax]
push ecx
push 0
lea ecx, [ebx + 010h]
push ecx
push eax
call dword ptr [edx + 034h]
jmp short loc_4ca1cd
loc_4ca16a:
push eax
call dword ptr [edx + 048h]
jmp near ptr loc_4ca0e6
loc_4ca173:
mov ecx, dword ptr [eax + ebp*1 + 01Ch]
test ecx, ecx
je short loc_4ca187
mov eax, dword ptr [eax + ebp*1]
mov dword ptr [esp + 05Ch], eax
jmp near ptr loc_4ca0f2
loc_4ca187:
mov eax, dword ptr ds:[unk_c97c30]
mov dword ptr [esp + 05Ch], eax
jmp near ptr loc_4ca0f2
loc_4ca195:
movsx eax, word ptr [esi + 01Ch]
mov edx, dword ptr [esi + 0Ch]
movsx ecx, word ptr [esi + 01Eh]
add edx, eax
mov dword ptr [esp + 02Ch], edx
mov edx, dword ptr [esp + 014h]
push edx
mov dword ptr [esp + 028h], eax
mov eax, dword ptr [esi + 010h]
add eax, ecx
lea edx, [esp + 028h]
push edx
mov dword ptr [esp + 038h], eax
mov eax, dword ptr [edi]
lea edx, [ebx + 010h]
push edx
mov dword ptr [esp + 034h], ecx
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 034h]
loc_4ca1cd:
test eax, eax
mov dword ptr [esp + 018h], eax
jl short loc_4ca1ef
mov eax, dword ptr [esp + 020h]
test eax, eax
je short loc_4ca1e1
or byte ptr [esi + 022h], 2
loc_4ca1e1:
mov eax, dword ptr [esp + 01Ch]
test eax, eax
je short loc_4ca1f7
or byte ptr [esi + 022h], 4
jmp short loc_4ca1f7
loc_4ca1ef:
mov edi, dword ptr [edi]
mov eax, dword ptr [edi]
push edi
call dword ptr [eax + 8]
loc_4ca1f7:
mov cl, byte ptr [esi + 020h]
and cl, 7
cmp cl, 5
jne short loc_4ca20c
mov eax, dword ptr [esp + 05Ch]
mov edx, dword ptr [eax]
push eax
call dword ptr [edx + 8]
loc_4ca20c:
mov eax, dword ptr [esp + 018h]
test eax, eax
jl short loc_4ca26e
loc_4ca214:
mov eax, dword ptr [ebx + 014h]
movzx ecx, byte ptr [esp + 013h]
mov edx, dword ptr [esi + 010h]
mov dword ptr [esi + 4], eax
mov eax, dword ptr [esi + 0Ch]
mov dword ptr [esi + 028h], eax
sar eax, cl
mov dword ptr [esi + 02Ch], edx
sar edx, cl
test eax, eax
mov dword ptr [esi + 0Ch], eax
mov dword ptr [esi + 010h], edx
jne short loc_4ca240
mov dword ptr [esi + 0Ch], 1
loc_4ca240:
test edx, edx
jne short loc_4ca24b
mov dword ptr [esi + 010h], 1
loc_4ca24b:
mov ecx, dword ptr [ebx + 010h]
mov dl, byte ptr [esp + 013h]
mov dword ptr [esi + 018h], ecx
mov ecx, dword ptr [esp + 058h]
pop edi
mov byte ptr [ebx + 0Bh], dl
mov eax, dword ptr [esi + 4]
pop ebp
pop ebx
mov dword ptr [ecx], eax
mov eax, 1
pop esi
add esp, 044h
ret
loc_4ca26e:
pop edi
pop ebp
pop ebx
xor eax, eax
pop esi
add esp, 044h
ret
loc_4ca278:
dd offset loc_4c9ffe
dd offset loc_4ca26e
dd offset loc_4ca0aa
dd offset loc_4ca26e
dd offset loc_4c9ffe
dd offset loc_4ca0aa
.text ends
end
