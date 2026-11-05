.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwD3D9GetRenderState:near
extern _RwD3D9SetRenderState:near
extern _RwD3D9SetTransformWorld:near
extern _Z13RwFrameGetLTMP7RwFrame:near
extern unk_c978e0:byte
public __rpD3D9SkinFFPAtomicRender
public loc_7c85cb
public loc_7c860a
public loc_7c86bb
public loc_7c86bf
public loc_7c86c1
public loc_7c86e6
.text segment byte public use32 'CODE'
__rpD3D9SkinFFPAtomicRender:
sub esp, 8
push ebx
mov ebx, dword ptr [esp + 010h]
push esi
push edi
mov eax, dword ptr [ebx + 4]
mov edi, dword ptr [esp + 020h]
test eax, eax
je short loc_7c85cb
push edi
call eax
add esp, 4
loc_7c85cb:
mov eax, dword ptr [edi + 4]
push eax
call near ptr _Z13RwFrameGetLTMP7RwFrame
mov esi, eax
push esi
call near ptr _RwD3D9SetTransformWorld
lea ecx, [esp + 028h]
push ecx
push 089h
call near ptr _RwD3D9GetRenderState
mov eax, dword ptr [esp + 030h]
add esp, 010h
test eax, eax
je near ptr loc_7c86bf
mov eax, dword ptr ds:[unk_c978e0]
test eax, eax
je short loc_7c860a
push 1
jmp near ptr loc_7c86c1
loc_7c860a:
test dword ptr [esi + 0Ch], 020001h
jne near ptr loc_7c86bf
fld dword ptr [esi + 4]
fld dword ptr [esi]
fld dword ptr [esi + 8]
fld st(1)
fmul st(0), st(2)
fld st(3)
fmul st(0), st(4)
mov dword ptr [esp + 0Ch], 03F8CCCCDh
mov dword ptr [esp + 010h], 03F666666h
faddp st(1), st(0)
mov eax, dword ptr [esp + 0Ch]
fld st(1)
fmul st(0), st(2)
faddp st(1), st(0)
fstp dword ptr [esp + 018h]
mov ecx, dword ptr [esp + 018h]
fstp st(0)
fstp st(0)
cmp ecx, eax
fstp st(0)
jg short loc_7c86bb
mov edx, dword ptr [esp + 010h]
cmp ecx, edx
jl short loc_7c86bb
fld dword ptr [esi + 014h]
fld dword ptr [esi + 010h]
fld dword ptr [esi + 018h]
fld st(1)
fmul st(0), st(2)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld st(1)
fmul st(0), st(2)
faddp st(1), st(0)
fstp dword ptr [esp + 018h]
mov ecx, dword ptr [esp + 018h]
fstp st(0)
fstp st(0)
cmp ecx, eax
fstp st(0)
jg short loc_7c86bb
cmp ecx, edx
jl short loc_7c86bb
fld dword ptr [esi + 024h]
fld dword ptr [esi + 020h]
fld dword ptr [esi + 028h]
fld st(1)
fmul st(0), st(2)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld st(1)
fmul st(0), st(2)
faddp st(1), st(0)
fstp dword ptr [esp + 018h]
mov ecx, dword ptr [esp + 018h]
fstp st(0)
fstp st(0)
cmp ecx, eax
fstp st(0)
jg short loc_7c86bb
cmp ecx, edx
jge short loc_7c86bf
loc_7c86bb:
push 1
jmp short loc_7c86c1
loc_7c86bf:
push 0
loc_7c86c1:
push 08Fh
call near ptr _RwD3D9SetRenderState
mov eax, dword ptr [ebx]
add esp, 8
test eax, eax
je short loc_7c86e6
mov edx, dword ptr [esp + 024h]
mov ecx, dword ptr [esp + 01Ch]
push edx
push 1
push edi
push ecx
call eax
add esp, 010h
loc_7c86e6:
pop edi
pop esi
pop ebx
add esp, 8
ret
db 090h,090h,090h
.text ends
end
