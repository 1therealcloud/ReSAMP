.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __RwD3D9RasterExtOffset:byte
extern __RwD3DDevice:byte
extern unk_c97c30:byte
extern unk_c97c34:byte
extern unk_c9bcc0:byte
extern unk_c9bff4:byte
public __rwD3D9CameraEndUpdate
public loc_7f992b
public loc_7f9937
public loc_7f9974
public loc_7f9975
public loc_7f999e
.text segment byte public use32 'CODE'
__rwD3D9CameraEndUpdate:
mov eax, dword ptr ds:[unk_c9bcc0]
mov edx, dword ptr ds:[__RwD3D9RasterExtOffset]
sub esp, 014h
push esi
mov esi, dword ptr [eax + 060h]
push edi
xor edi, edi
mov ecx, dword ptr [esi]
cmp dword ptr [edx + ecx*1 + 01Ch], edi
jne near ptr loc_7f999e
cmp byte ptr [ecx + 020h], 5
jne near ptr loc_7f999e
cmp dword ptr ds:[unk_c97c34], edi
je near ptr loc_7f999e
mov al, byte ptr [edx + ecx*1 + 9]
mov ecx, dword ptr [edx + ecx*1]
test al, 0Fh
je short loc_7f992b
mov edx, dword ptr [ecx]
push ebx
lea ebx, [esp + 0Ch]
and eax, 0FFh
push ebx
push edi
shr eax, 4
push eax
push ecx
call dword ptr [edx + 048h]
pop ebx
jmp short loc_7f9937
loc_7f992b:
mov eax, dword ptr [ecx]
lea edx, [esp + 8]
push edx
push edi
push ecx
call dword ptr [eax + 048h]
loc_7f9937:
movsx eax, word ptr [esi + 01Ch]
mov edx, dword ptr [esi + 0Ch]
mov dword ptr [esp + 0Ch], eax
movsx ecx, word ptr [esi + 01Eh]
add edx, eax
mov eax, dword ptr [esi + 010h]
add eax, ecx
mov dword ptr [esp + 010h], ecx
mov dword ptr [esp + 018h], eax
mov eax, dword ptr ds:[unk_c9bff4]
test eax, 01000100h
mov eax, dword ptr ds:[__RwD3DDevice]
mov dword ptr [esp + 014h], edx
lea edx, [esp + 0Ch]
mov ecx, dword ptr [eax]
je short loc_7f9974
push 1
jmp short loc_7f9975
loc_7f9974:
push edi
loc_7f9975:
push edx
mov edx, dword ptr [esp + 010h]
push edx
lea edx, [esp + 018h]
push edx
mov edx, dword ptr ds:[unk_c97c30]
push edx
push eax
call dword ptr [ecx + 088h]
mov eax, dword ptr [esp + 8]
push eax
mov ecx, dword ptr [eax]
call dword ptr [ecx + 8]
mov dword ptr ds:[unk_c97c34], edi
loc_7f999e:
mov dword ptr ds:[unk_c9bcc0], edi
pop edi
mov eax, 1
pop esi
add esp, 014h
ret
db 090h
.text ends
end
