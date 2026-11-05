.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z16RwTextureDestroyP9RwTexture:near
extern unk_c9ab74:byte
public _RpMatFXMaterialSetupEnvMap
public loc_811ee7
public loc_811f0d
public loc_811f2f
public loc_811f42
public loc_811f50
public loc_811f5f
public loc_811f80
public loc_811f94
public loc_811fb5
public loc_811fc3
public loc_811fd1
public loc_811fd3
public loc_811fe8
public loc_812018
.text segment byte public use32 'CODE'
_RpMatFXMaterialSetupEnvMap:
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
loc_811ee7:
mov ecx, dword ptr [esp + 010h]
mov ebp, 2
mov eax, ecx
and eax, 0FFh
lea eax, [eax + eax*2]
cmp dword ptr [edx + eax*8 + 014h], ebp
je short loc_811f42
inc bl
cmp bl, 2
mov byte ptr [esp + 010h], bl
jb short loc_811ee7
xor esi, esi
loc_811f0d:
mov edi, dword ptr [esp + 01Ch]
mov edx, dword ptr [edi + 054h]
inc edx
mov dword ptr [edi + 054h], edx
mov eax, dword ptr [esi + 4]
test eax, eax
je short loc_811f2f
push eax
call near ptr _Z16RwTextureDestroyP9RwTexture
add esp, 4
mov dword ptr [esi + 4], 0
loc_811f2f:
mov dword ptr [esi + 4], edi
mov esi, dword ptr [esp + 018h]
test esi, esi
jne short loc_811f50
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
pop ecx
ret
loc_811f42:
and ecx, 0FFh
lea ecx, [ecx + ecx*2]
lea esi, [edx + ecx*8]
jmp short loc_811f0d
loc_811f50:
mov edx, dword ptr ds:[unk_c9ab74]
xor bl, bl
mov byte ptr [esp + 018h], bl
mov edx, dword ptr [edx + esi*1]
loc_811f5f:
mov ecx, dword ptr [esp + 018h]
mov eax, ecx
and eax, 0FFh
lea eax, [eax + eax*2]
cmp dword ptr [edx + eax*8 + 014h], ebp
je short loc_811fb5
inc bl
cmp bl, 2
mov byte ptr [esp + 018h], bl
jb short loc_811f5f
xor eax, eax
loc_811f80:
mov edx, dword ptr [esp + 020h]
xor bl, bl
mov dword ptr [eax], edx
mov eax, dword ptr ds:[unk_c9ab74]
mov byte ptr [esp + 018h], bl
mov edx, dword ptr [eax + esi*1]
loc_811f94:
mov ecx, dword ptr [esp + 018h]
mov eax, ecx
and eax, 0FFh
lea eax, [eax + eax*2]
cmp dword ptr [edx + eax*8 + 014h], ebp
je short loc_811fc3
inc bl
cmp bl, 2
mov byte ptr [esp + 018h], bl
jb short loc_811f94
jmp short loc_811fd1
loc_811fb5:
and ecx, 0FFh
lea ecx, [ecx + ecx*2]
lea eax, [edx + ecx*8]
jmp short loc_811f80
loc_811fc3:
and ecx, 0FFh
lea ecx, [ecx + ecx*2]
lea eax, [edx + ecx*8]
jmp short loc_811fd3
loc_811fd1:
xor eax, eax
loc_811fd3:
mov edx, dword ptr [esp + 024h]
xor bl, bl
mov dword ptr [eax + 0Ch], edx
mov eax, dword ptr ds:[unk_c9ab74]
mov byte ptr [esp + 018h], bl
mov edx, dword ptr [eax + esi*1]
loc_811fe8:
mov ecx, dword ptr [esp + 018h]
mov eax, ecx
and eax, 0FFh
lea eax, [eax + eax*2]
cmp dword ptr [edx + eax*8 + 014h], ebp
je short loc_812018
inc bl
cmp bl, 2
mov byte ptr [esp + 018h], bl
jb short loc_811fe8
mov edx, dword ptr [esp + 028h]
xor eax, eax
pop edi
mov dword ptr [eax + 8], edx
mov eax, esi
pop esi
pop ebp
pop ebx
pop ecx
ret
loc_812018:
and ecx, 0FFh
pop edi
lea ecx, [ecx + ecx*2]
lea eax, [edx + ecx*8]
mov edx, dword ptr [esp + 024h]
mov dword ptr [eax + 8], edx
mov eax, esi
pop esi
pop ebp
pop ebx
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
