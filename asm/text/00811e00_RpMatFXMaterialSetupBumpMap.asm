.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RpMatFXMaterialSetBumpMapTexture:near
extern unk_c9ab74:byte
public _RpMatFXMaterialSetupBumpMap
public loc_811e1d
public loc_811e31
public loc_811e52
public loc_811e62
public loc_811e70
public loc_811e7e
public loc_811eae
.text segment byte public use32 'CODE'
_RpMatFXMaterialSetupBumpMap:
mov eax, dword ptr [esp + 8]
push ebx
push esi
push edi
mov edi, dword ptr [esp + 010h]
push eax
push edi
call near ptr _RpMatFXMaterialSetBumpMapTexture
add esp, 8
test eax, eax
jne short loc_811e1d
pop edi
pop esi
pop ebx
ret
loc_811e1d:
mov ecx, dword ptr ds:[unk_c9ab74]
xor bl, bl
mov byte ptr [esp + 014h], bl
mov esi, 1
mov edx, dword ptr [ecx + edi*1]
loc_811e31:
mov ecx, dword ptr [esp + 014h]
mov eax, ecx
and eax, 0FFh
lea eax, [eax + eax*2]
cmp dword ptr [edx + eax*8 + 014h], esi
je short loc_811e62
inc bl
cmp bl, 2
mov byte ptr [esp + 014h], bl
jb short loc_811e31
xor eax, eax
loc_811e52:
mov edx, dword ptr [esp + 018h]
test edi, edi
mov dword ptr [eax], edx
jne short loc_811e70
pop edi
pop esi
xor eax, eax
pop ebx
ret
loc_811e62:
and ecx, 0FFh
lea ecx, [ecx + ecx*2]
lea eax, [edx + ecx*8]
jmp short loc_811e52
loc_811e70:
mov eax, dword ptr ds:[unk_c9ab74]
xor bl, bl
mov byte ptr [esp + 014h], bl
mov edx, dword ptr [eax + edi*1]
loc_811e7e:
mov ecx, dword ptr [esp + 014h]
mov eax, ecx
and eax, 0FFh
lea eax, [eax + eax*2]
cmp dword ptr [edx + eax*8 + 014h], esi
je short loc_811eae
inc bl
cmp bl, 2
mov byte ptr [esp + 014h], bl
jb short loc_811e7e
fld dword ptr [esp + 01Ch]
xor eax, eax
fchs
fstp dword ptr [eax + 0Ch]
mov eax, edi
pop edi
pop esi
pop ebx
ret
loc_811eae:
fld dword ptr [esp + 01Ch]
and ecx, 0FFh
fchs
lea ecx, [ecx + ecx*2]
fstp dword ptr [edx + ecx*8 + 0Ch]
lea eax, [edx + ecx*8]
mov eax, edi
pop edi
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
