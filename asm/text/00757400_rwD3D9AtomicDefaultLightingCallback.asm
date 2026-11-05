.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _AmbientSaturated:byte
extern _RpAtomicGetWorldBoundingSphere:near
extern _RwD3D9SetRenderState:near
extern _RwEngineInstance:byte
extern _Z13RwFrameGetLTMP7RwFrame:near
extern __rwD3D9LightDirectionalEnable:near
extern __rwD3D9LightLocalEnable:near
extern __rwD3D9LightsEnable:near
extern unk_8e241c:byte
extern unk_8e2420:byte
extern unk_8e2424:byte
public __rwD3D9AtomicDefaultLightingCallback
public loc_757467
public loc_75748a
public loc_7574b7
public loc_7574bf
public loc_7574d1
public loc_7574d3
public loc_757503
public loc_757514
public loc_7575aa
public loc_7575b8
public loc_7575c2
public loc_7575d9
.text segment byte public use32 'CODE'
__rwD3D9AtomicDefaultLightingCallback:
sub esp, 8
push ebx
push ebp
mov ebp, dword ptr [esp + 014h]
mov eax, dword ptr [ebp + 018h]
mov ebx, dword ptr [eax + 8]
test bl, 020h
je near ptr loc_7575d9
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr [eax + 4]
test ecx, ecx
je near ptr loc_7575d9
mov dword ptr ds:[_AmbientSaturated], 0
mov dword ptr ds:[unk_8e241c], 0
mov dword ptr ds:[unk_8e2420], 0
mov dword ptr ds:[unk_8e2424], 03F800000h
mov eax, dword ptr [eax + 4]
push esi
push edi
mov dword ptr [esp + 010h], 0
mov esi, dword ptr [eax + 03Ch]
lea edi, [eax + 03Ch]
cmp esi, edi
je short loc_7574d1
loc_757467:
lea eax, [esi - 034h]
test eax, eax
je short loc_7574bf
test byte ptr [eax + 2], 1
je short loc_7574bf
cmp byte ptr [eax + 1], 1
jne short loc_75748a
test bl, 010h
je short loc_7574bf
push eax
call near ptr __rwD3D9LightDirectionalEnable
add esp, 4
jmp short loc_7574b7
loc_75748a:
fld dword ptr ds:[_AmbientSaturated]
fadd dword ptr [eax + 018h]
fstp dword ptr ds:[_AmbientSaturated]
fld dword ptr ds:[unk_8e241c]
fadd dword ptr [eax + 01Ch]
fstp dword ptr ds:[unk_8e241c]
fld dword ptr ds:[unk_8e2420]
fadd dword ptr [eax + 020h]
fstp dword ptr ds:[unk_8e2420]
loc_7574b7:
mov dword ptr [esp + 010h], 1
loc_7574bf:
mov esi, dword ptr [esi]
cmp esi, edi
jne short loc_757467
mov eax, dword ptr [esp + 010h]
test eax, eax
je short loc_7574d1
push -1
jmp short loc_7574d3
loc_7574d1:
push 0
loc_7574d3:
push 08Bh
call near ptr _RwD3D9SetRenderState
add esp, 8
test bl, 010h
je near ptr loc_7575c2
mov eax, dword ptr ds:[_RwEngineInstance]
lea ecx, [ebp + 064h]
mov dword ptr [esp + 014h], ecx
inc word ptr [eax + 0Ah]
mov ebx, dword ptr [ecx]
cmp ebx, ecx
je near ptr loc_7575c2
loc_757503:
mov eax, dword ptr [ebx + 8]
mov edi, dword ptr [eax + 040h]
lea ebp, [eax + 040h]
cmp edi, ebp
je near ptr loc_7575b8
loc_757514:
mov eax, dword ptr [edi + 8]
test eax, eax
je near ptr loc_7575aa
mov ecx, dword ptr ds:[_RwEngineInstance]
mov cx, word ptr [ecx + 0Ah]
cmp word ptr [eax + 03Ch], cx
je short loc_7575aa
test byte ptr [eax + 2], 1
je short loc_7575aa
mov word ptr [eax + 03Ch], cx
mov edx, dword ptr [edi + 8]
mov eax, dword ptr [edx + 4]
push eax
call near ptr _Z13RwFrameGetLTMP7RwFrame
mov ecx, dword ptr [esp + 020h]
mov esi, eax
push ecx
add esi, 030h
call near ptr _RpAtomicGetWorldBoundingSphere
fld dword ptr [eax]
fsub dword ptr [esi]
fld dword ptr [eax + 4]
mov ecx, dword ptr [edi + 8]
add esp, 8
fsub dword ptr [esi + 4]
fld dword ptr [eax + 8]
fsub dword ptr [esi + 8]
fld dword ptr [ecx + 014h]
fadd dword ptr [eax + 0Ch]
fld st(2)
fmul st(0), st(3)
fld st(4)
fmul st(0), st(5)
faddp st(1), st(0)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(1)
fmul st(0), st(2)
fcompp
fstp st(0)
fstp st(0)
fnstsw ax
fstp st(0)
and eax, 04100h
fstp st(0)
jne short loc_7575aa
push ecx
call near ptr __rwD3D9LightLocalEnable
mov ecx, dword ptr [esp + 014h]
add esp, 4
or ecx, eax
mov dword ptr [esp + 010h], ecx
loc_7575aa:
mov edi, dword ptr [edi]
cmp edi, ebp
jne near ptr loc_757514
mov ecx, dword ptr [esp + 014h]
loc_7575b8:
mov ebx, dword ptr [ebx]
cmp ebx, ecx
jne near ptr loc_757503
loc_7575c2:
mov edx, dword ptr [esp + 010h]
push 1
push edx
call near ptr __rwD3D9LightsEnable
add esp, 8
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
loc_7575d9:
push 1
push 0
call near ptr __rwD3D9LightsEnable
add esp, 8
pop ebp
pop ebx
add esp, 8
ret
db 090h,090h,090h,090h,090h
.text ends
end
