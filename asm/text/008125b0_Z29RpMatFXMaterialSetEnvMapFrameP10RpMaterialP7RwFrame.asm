.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c9ab74:byte
public _Z29RpMatFXMaterialSetEnvMapFrameP10RpMaterialP7RwFrame
public loc_8125ca
public loc_8125f7
.text segment byte public use32 'CODE'
_Z29RpMatFXMaterialSetEnvMapFrameP10RpMaterialP7RwFrame:
mov eax, dword ptr ds:[unk_c9ab74]
push ebx
push esi
push edi
mov edi, dword ptr [esp + 010h]
xor bl, bl
mov esi, dword ptr [eax + edi*1]
mov byte ptr [esp + 010h], bl
mov eax, 2
loc_8125ca:
mov edx, dword ptr [esp + 010h]
mov ecx, edx
and ecx, 0FFh
lea ecx, [ecx + ecx*2]
cmp dword ptr [esi + ecx*8 + 014h], eax
je short loc_8125f7
inc bl
db 03Ah,0D8h ; cmp bl, al
mov byte ptr [esp + 010h], bl
jb short loc_8125ca
mov edx, dword ptr [esp + 014h]
mov eax, edi
xor ecx, ecx
pop edi
pop esi
mov dword ptr [ecx], edx
pop ebx
ret
loc_8125f7:
mov eax, dword ptr [esp + 014h]
and edx, 0FFh
lea edx, [edx + edx*2]
lea ecx, [esi + edx*8]
mov dword ptr [ecx], eax
mov eax, edi
pop edi
pop esi
pop ebx
ret
db 090h
.text ends
end
