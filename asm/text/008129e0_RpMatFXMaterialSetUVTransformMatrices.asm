.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c9ab74:byte
public _RpMatFXMaterialSetUVTransformMatrices
public loc_8129f5
public loc_812a28
.text segment byte public use32 'CODE'
_RpMatFXMaterialSetUVTransformMatrices:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr ds:[unk_c9ab74]
push ebx
xor bl, bl
push esi
mov esi, dword ptr [ecx + eax*1]
mov byte ptr [esp + 0Ch], bl
loc_8129f5:
mov edx, dword ptr [esp + 0Ch]
mov ecx, edx
and ecx, 0FFh
lea ecx, [ecx + ecx*2]
cmp dword ptr [esi + ecx*8 + 014h], 5
je short loc_812a28
inc bl
cmp bl, 2
mov byte ptr [esp + 0Ch], bl
jb short loc_8129f5
mov edx, dword ptr [esp + 010h]
xor ecx, ecx
pop esi
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 010h]
mov dword ptr [ecx + 4], edx
pop ebx
ret
loc_812a28:
and edx, 0FFh
lea edx, [edx + edx*2]
lea ecx, [esi + edx*8]
mov edx, dword ptr [esp + 010h]
pop esi
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 010h]
mov dword ptr [ecx + 4], edx
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
