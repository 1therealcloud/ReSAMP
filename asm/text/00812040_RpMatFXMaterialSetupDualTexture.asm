.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z16RwTextureDestroyP9RwTexture:near
extern __rpMatFXSetupDualRenderState:near
extern unk_c9ab74:byte
public _RpMatFXMaterialSetupDualTexture
public loc_81205c
public loc_81207d
public loc_81209d
public loc_8120c2
public loc_8120d0
public loc_8120df
public loc_812100
public loc_812129
.text segment byte public use32 'CODE'
_RpMatFXMaterialSetupDualTexture:
push ecx
mov eax, dword ptr ds:[unk_c9ab74]
mov ecx, dword ptr [esp + 8]
push ebx
push ebp
mov edx, dword ptr [eax + ecx*1]
xor bl, bl
push esi
push edi
mov byte ptr [esp + 010h], bl
mov ebp, 4
loc_81205c:
mov ecx, dword ptr [esp + 010h]
mov eax, ecx
and eax, 0FFh
lea eax, [eax + eax*2]
cmp dword ptr [edx + eax*8 + 014h], ebp
je short loc_8120c2
inc bl
cmp bl, 2
mov byte ptr [esp + 010h], bl
jb short loc_81205c
xor esi, esi
loc_81207d:
mov edi, dword ptr [esp + 01Ch]
mov edx, dword ptr [edi + 054h]
inc edx
mov dword ptr [edi + 054h], edx
mov eax, dword ptr [esi]
test eax, eax
je short loc_81209d
push eax
call near ptr _Z16RwTextureDestroyP9RwTexture
add esp, 4
mov dword ptr [esi], 0
loc_81209d:
push 2
push esi
mov dword ptr [esi], edi
call near ptr __rpMatFXSetupDualRenderState
push 1
push esi
call near ptr __rpMatFXSetupDualRenderState
mov edi, dword ptr [esp + 028h]
add esp, 010h
test edi, edi
jne short loc_8120d0
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
pop ecx
ret
loc_8120c2:
and ecx, 0FFh
lea ecx, [ecx + ecx*2]
lea esi, [edx + ecx*8]
jmp short loc_81207d
loc_8120d0:
mov edx, dword ptr ds:[unk_c9ab74]
xor bl, bl
mov byte ptr [esp + 018h], bl
mov edx, dword ptr [edx + edi*1]
loc_8120df:
mov ecx, dword ptr [esp + 018h]
mov eax, ecx
and eax, 0FFh
lea eax, [eax + eax*2]
cmp dword ptr [edx + eax*8 + 014h], ebp
je short loc_812129
inc bl
cmp bl, 2
mov byte ptr [esp + 018h], bl
jb short loc_8120df
xor esi, esi
loc_812100:
mov edx, dword ptr [esp + 020h]
mov eax, dword ptr [esp + 024h]
push 0Ah
push esi
mov dword ptr [esi + 4], edx
mov dword ptr [esi + 8], eax
call near ptr __rpMatFXSetupDualRenderState
push 0Bh
push esi
call near ptr __rpMatFXSetupDualRenderState
add esp, 010h
mov eax, edi
pop edi
pop esi
pop ebp
pop ebx
pop ecx
ret
loc_812129:
and ecx, 0FFh
lea ecx, [ecx + ecx*2]
lea esi, [edx + ecx*8]
jmp short loc_812100
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
