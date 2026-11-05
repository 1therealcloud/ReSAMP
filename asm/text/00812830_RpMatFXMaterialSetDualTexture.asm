.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z16RwTextureDestroyP9RwTexture:near
extern __rpMatFXSetupDualRenderState:near
extern unk_c9ab74:byte
public _RpMatFXMaterialSetDualTexture
public loc_81284b
public loc_81286c
public loc_81288c
public loc_8128a8
.text segment byte public use32 'CODE'
_RpMatFXMaterialSetDualTexture:
mov eax, dword ptr ds:[unk_c9ab74]
push ebx
push ebp
mov ebp, dword ptr [esp + 0Ch]
xor bl, bl
push esi
mov edx, dword ptr [eax + ebp*1]
push edi
mov byte ptr [esp + 014h], bl
mov esi, 4
loc_81284b:
mov ecx, dword ptr [esp + 014h]
mov eax, ecx
and eax, 0FFh
lea eax, [eax + eax*2]
cmp dword ptr [edx + eax*8 + 014h], esi
je short loc_8128a8
inc bl
cmp bl, 2
mov byte ptr [esp + 014h], bl
jb short loc_81284b
xor esi, esi
loc_81286c:
mov edi, dword ptr [esp + 018h]
mov edx, dword ptr [edi + 054h]
inc edx
mov dword ptr [edi + 054h], edx
mov eax, dword ptr [esi]
test eax, eax
je short loc_81288c
push eax
call near ptr _Z16RwTextureDestroyP9RwTexture
add esp, 4
mov dword ptr [esi], 0
loc_81288c:
push 2
push esi
mov dword ptr [esi], edi
call near ptr __rpMatFXSetupDualRenderState
push 1
push esi
call near ptr __rpMatFXSetupDualRenderState
add esp, 010h
mov eax, ebp
pop edi
pop esi
pop ebp
pop ebx
ret
loc_8128a8:
and ecx, 0FFh
lea ecx, [ecx + ecx*2]
lea esi, [edx + ecx*8]
jmp short loc_81286c
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
