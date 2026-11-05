.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwD3D9GetRenderState:near
extern _RwEngineInstance:byte
extern __RwD3DDevice:byte
extern fOne:byte
extern unk_875294:byte
public __rpD3D9VertexShaderUpdateFogData
public loc_7618ed
public loc_761917
public loc_761927
.text segment byte public use32 'CODE'
__rpD3D9VertexShaderUpdateFogData:
mov eax, dword ptr [esp + 4]
sub esp, 010h
mov al, byte ptr [eax + 3]
and al, 3
cmp al, 1
je short loc_7618ed
jbe short loc_761927
cmp al, 3
ja short loc_761927
lea ecx, [esp + 014h]
push ecx
push 026h
call near ptr _RwD3D9GetRenderState
fld dword ptr [esp + 01Ch]
fmul dword ptr ds:[unk_875294]
add esp, 8
mov dword ptr [esp + 4], 0
db 0D9h,05Ch,024h,00h ; fstp dword ptr [esp]
jmp short loc_761917
loc_7618ed:
mov edx, dword ptr ds:[_RwEngineInstance]
mov eax, dword ptr [edx]
fld dword ptr [eax + 088h]
fld dword ptr [eax + 084h]
fsub st(0), st(1)
fdivr dword ptr ds:[fOne]
db 0D9h,054h,024h,00h ; fst dword ptr [esp]
fmul st(0), st(1)
fchs
fstp dword ptr [esp + 4]
fstp st(0)
loc_761917:
mov dword ptr [esp + 8], 0
mov dword ptr [esp + 0Ch], 03F800000h
loc_761927:
mov eax, dword ptr ds:[__RwD3DDevice]
push esi
mov esi, dword ptr [esp + 01Ch]
lea edx, [esp + 4]
mov ecx, dword ptr [eax]
push 1
push edx
xor edx, edx
mov dl, byte ptr [esi + 1]
push edx
push eax
call dword ptr [ecx + 0178h]
pop esi
add esp, 010h
ret
db 090h,090h,090h,090h
.text ends
end
