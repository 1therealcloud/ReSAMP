.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __rpMatFXSetupDualRenderState:near
extern unk_c9ab74:byte
public _RpMatFXMaterialSetDualBlendModes
public loc_8128da
public loc_8128fb
public loc_812922
.text segment byte public use32 'CODE'
_RpMatFXMaterialSetDualBlendModes:
mov eax, dword ptr ds:[unk_c9ab74]
push ebx
push esi
push edi
mov edi, dword ptr [esp + 010h]
xor bl, bl
mov esi, 4
mov edx, dword ptr [eax + edi*1]
mov byte ptr [esp + 010h], bl
loc_8128da:
mov ecx, dword ptr [esp + 010h]
mov eax, ecx
and eax, 0FFh
lea eax, [eax + eax*2]
cmp dword ptr [edx + eax*8 + 014h], esi
je short loc_812922
inc bl
cmp bl, 2
mov byte ptr [esp + 010h], bl
jb short loc_8128da
xor esi, esi
loc_8128fb:
mov edx, dword ptr [esp + 014h]
mov eax, dword ptr [esp + 018h]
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
pop ebx
ret
loc_812922:
and ecx, 0FFh
lea ecx, [ecx + ecx*2]
lea esi, [edx + ecx*8]
jmp short loc_8128fb
.text ends
end
