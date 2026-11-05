.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwD3D9DynamicVertexBufferLock:near
extern __RwD3DDevice:byte
extern _rxD3D9Im2DRenderFlush:near
extern unk_c980e0:byte
extern unk_c980e4:byte
extern unk_c980e8:byte
extern unk_c9bcc0:byte
public __rwD3D9Im2DRenderLine
public loc_7fb6a2
public loc_7fb6cb
public loc_7fb6e6
public loc_7fb801
.text segment byte public use32 'CODE'
__rwD3D9Im2DRenderLine:
sub esp, 8
mov eax, dword ptr ds:[unk_c9bcc0]
push esi
mov dword ptr [esp + 4], 0
mov esi, dword ptr [eax + 060h]
mov eax, dword ptr ds:[unk_c980e0]
test eax, eax
je short loc_7fb6cb
mov eax, dword ptr ds:[unk_c980e4]
lea ecx, [eax + 2]
cmp ecx, 02492h
jbe short loc_7fb6a2
mov eax, dword ptr ds:[unk_c980e8]
lea ecx, [esp + 4]
push 02800h
push ecx
mov dword ptr ds:[unk_c980e4], 0
mov edx, dword ptr [eax]
push 038h
push 0
push eax
call dword ptr [edx + 02Ch]
jmp short loc_7fb6e6
loc_7fb6a2:
mov ecx, dword ptr ds:[unk_c980e8]
push ebx
lea ebx, [esp + 8]
push 01800h
mov edx, dword ptr [ecx]
push ebx
lea ebx, [eax*8]
push 038h
sub ebx, eax
shl ebx, 2
push ebx
push ecx
call dword ptr [edx + 02Ch]
pop ebx
jmp short loc_7fb6e6
loc_7fb6cb:
lea eax, [esp + 4]
push offset unk_c980e4
push eax
push offset unk_c980e8
push 2
push 01Ch
call near ptr _RwD3D9DynamicVertexBufferLock
add esp, 014h
loc_7fb6e6:
mov edx, dword ptr [esp + 4]
test edx, edx
je near ptr loc_7fb801
movsx ecx, word ptr [esi + 01Ch]
movsx eax, word ptr [esi + 01Eh]
mov dword ptr [esp + 8], ecx
mov ecx, dword ptr [esp + 010h]
fild dword ptr [esp + 8]
mov dword ptr [esp + 8], eax
mov eax, dword ptr [esp + 018h]
fild dword ptr [esp + 8]
lea esi, [eax*8]
sub esi, eax
fld st(1)
fadd dword ptr [ecx + esi*4]
lea eax, [ecx + esi*4]
fstp dword ptr [edx]
mov edx, dword ptr [esp + 4]
fld st(0)
fadd dword ptr [eax + 4]
fstp dword ptr [edx + 4]
mov esi, dword ptr [esp + 4]
mov edx, dword ptr [eax + 8]
fxch st(1)
mov dword ptr [esi + 8], edx
mov esi, dword ptr [esp + 4]
mov edx, dword ptr [eax + 0Ch]
mov dword ptr [esi + 0Ch], edx
mov esi, dword ptr [esp + 4]
mov edx, dword ptr [eax + 010h]
mov dword ptr [esi + 010h], edx
mov esi, dword ptr [esp + 4]
mov edx, dword ptr [eax + 014h]
mov dword ptr [esi + 014h], edx
mov edx, dword ptr [esp + 4]
mov eax, dword ptr [eax + 018h]
mov dword ptr [edx + 018h], eax
mov eax, dword ptr [esp + 01Ch]
lea edx, [eax*8]
sub edx, eax
fadd dword ptr [ecx + edx*4]
lea eax, [ecx + edx*4]
mov ecx, dword ptr [esp + 4]
fstp dword ptr [ecx + 01Ch]
mov edx, dword ptr [esp + 4]
fadd dword ptr [eax + 4]
fstp dword ptr [edx + 020h]
mov edx, dword ptr [esp + 4]
mov ecx, dword ptr [eax + 8]
mov dword ptr [edx + 024h], ecx
mov edx, dword ptr [esp + 4]
mov ecx, dword ptr [eax + 0Ch]
mov dword ptr [edx + 028h], ecx
mov edx, dword ptr [esp + 4]
mov ecx, dword ptr [eax + 010h]
mov dword ptr [edx + 02Ch], ecx
mov edx, dword ptr [esp + 4]
mov ecx, dword ptr [eax + 014h]
mov dword ptr [edx + 030h], ecx
mov ecx, dword ptr [esp + 4]
mov eax, dword ptr [eax + 018h]
mov dword ptr [ecx + 034h], eax
mov eax, dword ptr ds:[unk_c980e8]
push eax
mov edx, dword ptr [eax]
call dword ptr [edx + 030h]
call near ptr _rxD3D9Im2DRenderFlush
mov eax, dword ptr ds:[__RwD3DDevice]
mov edx, dword ptr ds:[unk_c980e4]
push 1
push edx
mov ecx, dword ptr [eax]
push 2
push eax
call dword ptr [ecx + 0144h]
mov esi, dword ptr ds:[unk_c980e4]
xor ecx, ecx
add esi, 2
test eax, eax
setge cl
mov dword ptr ds:[unk_c980e4], esi
mov eax, ecx
pop esi
add esp, 8
ret
loc_7fb801:
xor eax, eax
pop esi
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
