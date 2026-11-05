.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _AmbientSaturated:byte
extern _RwD3D9SetMaterial:near
extern _RwD3D9SetRenderState:near
extern material:byte
extern unk_859a3c:byte
extern unk_8d12dc:byte
extern unk_8d12e0:byte
extern unk_8d12e4:byte
extern unk_8d12e8:byte
extern unk_8d12ec:byte
extern unk_8d12f0:byte
extern unk_8d12f8:byte
extern unk_8d12fc:byte
extern unk_8d1300:byte
extern unk_8d1308:byte
extern unk_8d130c:byte
extern unk_8d1310:byte
extern unk_8d1318:byte
extern unk_8e241c:byte
extern unk_8e2420:byte
public sub_5da790
public loc_5da909
public loc_5da9b2
public loc_5daa0f
public loc_5daa45
public loc_5daa7d
public loc_5daa9f
.text segment byte public use32 'CODE'
sub_5da790:
mov eax, dword ptr [esp + 010h]
push ebx
mov ebx, dword ptr [esp + 010h]
mov ecx, eax
mov edx, eax
mov dword ptr ds:[unk_8d1300], eax
mov eax, dword ptr [esp + 018h]
and ebx, 048h
test bl, 040h
push esi
mov dword ptr ds:[unk_8d12fc], ecx
mov dword ptr ds:[unk_8d12f8], edx
mov dword ptr ds:[unk_8d1318], eax
je near ptr loc_5da9b2
mov esi, dword ptr [esp + 010h]
cmp dword ptr [esi], -1
je near ptr loc_5da9b2
test bl, 8
movzx ecx, byte ptr [esi]
mov eax, dword ptr [esp + 0Ch]
mov dword ptr [esp + 018h], ecx
fld dword ptr [eax + 8]
fmul dword ptr ds:[unk_859a3c]
fild dword ptr [esp + 018h]
fmul st(0), st(1)
fstp dword ptr ds:[material]
movzx edx, byte ptr [esi + 1]
mov dword ptr [esp + 018h], edx
fild dword ptr [esp + 018h]
fmul st(0), st(1)
fstp dword ptr ds:[unk_8d12dc]
movzx ecx, byte ptr [esi + 2]
mov dword ptr [esp + 018h], ecx
fild dword ptr [esp + 018h]
fmul st(0), st(1)
fstp dword ptr ds:[unk_8d12e0]
movzx edx, byte ptr [esi + 3]
mov dword ptr [esp + 018h], edx
fstp st(0)
fild dword ptr [esp + 018h]
fmul dword ptr ds:[unk_859a3c]
fstp dword ptr ds:[unk_8d12e4]
fld dword ptr [eax]
fmul dword ptr ds:[unk_859a3c]
fstp dword ptr [esp + 018h]
je near ptr loc_5da909
movzx ecx, byte ptr [esi + 1]
movzx edx, byte ptr [esi + 2]
xor eax, eax
mov ah, byte ptr [esi + 3]
mov al, byte ptr [esi]
shl eax, 8
or eax, ecx
shl eax, 8
or eax, edx
push eax
push 08Bh
call near ptr _RwD3D9SetRenderState
push 1
push 08Dh
call near ptr _RwD3D9SetRenderState
push 1
push 093h
call near ptr _RwD3D9SetRenderState
push 0
push 094h
call near ptr _RwD3D9SetRenderState
mov dword ptr ds:[unk_8d12e8], 0
mov dword ptr ds:[unk_8d12ec], 0
mov dword ptr ds:[unk_8d12f0], 0
movzx eax, byte ptr [esi]
mov dword ptr [esp + 03Ch], eax
add esp, 020h
fild dword ptr [esp + 01Ch]
fmul dword ptr ds:[_AmbientSaturated]
fmul dword ptr [esp + 018h]
fstp dword ptr ds:[unk_8d1308]
movzx ecx, byte ptr [esi + 1]
mov dword ptr [esp + 01Ch], ecx
fild dword ptr [esp + 01Ch]
fmul dword ptr ds:[unk_8e241c]
fmul dword ptr [esp + 018h]
fstp dword ptr ds:[unk_8d130c]
movzx edx, byte ptr [esi + 2]
mov dword ptr [esp + 01Ch], edx
fild dword ptr [esp + 01Ch]
fmul dword ptr ds:[unk_8e2420]
fmul dword ptr [esp + 018h]
fstp dword ptr ds:[unk_8d1310]
jmp near ptr loc_5daa9f
loc_5da909:
push -1
push 08Bh
call near ptr _RwD3D9SetRenderState
push 0
push 08Dh
call near ptr _RwD3D9SetRenderState
push 0
push 093h
call near ptr _RwD3D9SetRenderState
push 0
push 094h
call near ptr _RwD3D9SetRenderState
movzx eax, byte ptr [esi]
mov dword ptr [esp + 03Ch], eax
add esp, 020h
fild dword ptr [esp + 01Ch]
fmul dword ptr ds:[_AmbientSaturated]
fmul dword ptr [esp + 018h]
fstp dword ptr ds:[unk_8d12e8]
movzx ecx, byte ptr [esi + 1]
mov dword ptr [esp + 01Ch], ecx
fild dword ptr [esp + 01Ch]
fmul dword ptr ds:[unk_8e241c]
fmul dword ptr [esp + 018h]
fstp dword ptr ds:[unk_8d12ec]
movzx edx, byte ptr [esi + 2]
mov dword ptr [esp + 01Ch], edx
mov dword ptr ds:[unk_8d1308], 0
mov dword ptr ds:[unk_8d130c], 0
fild dword ptr [esp + 01Ch]
mov dword ptr ds:[unk_8d1310], 0
fmul dword ptr ds:[unk_8e2420]
fmul dword ptr [esp + 018h]
fstp dword ptr ds:[unk_8d12f0]
jmp near ptr loc_5daa9f
loc_5da9b2:
mov esi, dword ptr [esp + 0Ch]
fld dword ptr [esi + 8]
push -1
fst dword ptr ds:[material]
push 08Bh
fst dword ptr ds:[unk_8d12dc]
mov dword ptr ds:[unk_8d12e4], 03F800000h
fstp dword ptr ds:[unk_8d12e0]
call near ptr _RwD3D9SetRenderState
push 0
push 093h
call near ptr _RwD3D9SetRenderState
add esp, 010h
test bl, 8
je short loc_5daa0f
push 1
push 08Dh
call near ptr _RwD3D9SetRenderState
push 1
push 094h
call near ptr _RwD3D9SetRenderState
jmp short loc_5daa45
loc_5daa0f:
push 0
push 08Dh
call near ptr _RwD3D9SetRenderState
push 0
push 094h
call near ptr _RwD3D9SetRenderState
mov dword ptr ds:[unk_8d1308], 0
mov dword ptr ds:[unk_8d130c], 0
mov dword ptr ds:[unk_8d1310], 0
loc_5daa45:
mov eax, dword ptr [esi]
add esp, 010h
cmp eax, 03F800000h
je short loc_5daa7d
fld dword ptr ds:[_AmbientSaturated]
fmul dword ptr [esi]
fstp dword ptr ds:[unk_8d12e8]
fld dword ptr ds:[unk_8e241c]
fmul dword ptr [esi]
fstp dword ptr ds:[unk_8d12ec]
fld dword ptr ds:[unk_8e2420]
fmul dword ptr [esi]
fstp dword ptr ds:[unk_8d12f0]
jmp short loc_5daa9f
loc_5daa7d:
mov eax, dword ptr ds:[_AmbientSaturated]
mov ecx, dword ptr ds:[unk_8e241c]
mov edx, dword ptr ds:[unk_8e2420]
mov dword ptr ds:[unk_8d12e8], eax
mov dword ptr ds:[unk_8d12ec], ecx
mov dword ptr ds:[unk_8d12f0], edx
loc_5daa9f:
push offset material
call near ptr _RwD3D9SetMaterial
add esp, 4
pop esi
mov eax, 1
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
