.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c9ab74:byte
public _RpMatFXMaterialGetUVTransformMatrices
public loc_812a65
public loc_812a88
public loc_812a94
public loc_812aa3
public loc_812aa4
.text segment byte public use32 'CODE'
_RpMatFXMaterialGetUVTransformMatrices:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr ds:[unk_c9ab74]
push ebx
xor bl, bl
push esi
mov esi, dword ptr [ecx + eax*1]
mov byte ptr [esp + 0Ch], bl
loc_812a65:
mov edx, dword ptr [esp + 0Ch]
mov ecx, edx
and ecx, 0FFh
lea ecx, [ecx + ecx*2]
cmp dword ptr [esi + ecx*8 + 014h], 5
je short loc_812aa4
inc bl
cmp bl, 2
mov byte ptr [esp + 0Ch], bl
jb short loc_812a65
xor ecx, ecx
loc_812a88:
mov edx, dword ptr [esp + 010h]
test edx, edx
je short loc_812a94
mov esi, dword ptr [ecx]
mov dword ptr [edx], esi
loc_812a94:
mov edx, dword ptr [esp + 014h]
pop esi
pop ebx
test edx, edx
je short loc_812aa3
mov ecx, dword ptr [ecx + 4]
mov dword ptr [edx], ecx
loc_812aa3:
ret
loc_812aa4:
and edx, 0FFh
lea edx, [edx + edx*2]
lea ecx, [esi + edx*8]
jmp short loc_812a88
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
