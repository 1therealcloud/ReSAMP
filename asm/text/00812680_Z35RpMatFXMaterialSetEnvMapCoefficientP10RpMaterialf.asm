.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c9ab74:byte
public _Z35RpMatFXMaterialSetEnvMapCoefficientP10RpMaterialf
public loc_81269a
public loc_8126c8
.text segment byte public use32 'CODE'
_Z35RpMatFXMaterialSetEnvMapCoefficientP10RpMaterialf:
mov eax, dword ptr ds:[unk_c9ab74]
push ebx
push esi
push edi
mov edi, dword ptr [esp + 010h]
xor bl, bl
mov esi, dword ptr [eax + edi*1]
mov byte ptr [esp + 010h], bl
mov eax, 2
loc_81269a:
mov edx, dword ptr [esp + 010h]
mov ecx, edx
and ecx, 0FFh
lea ecx, [ecx + ecx*2]
cmp dword ptr [esi + ecx*8 + 014h], eax
je short loc_8126c8
inc bl
db 03Ah,0D8h ; cmp bl, al
mov byte ptr [esp + 010h], bl
jb short loc_81269a
mov eax, dword ptr [esp + 014h]
xor ecx, ecx
mov dword ptr [ecx + 8], eax
mov eax, edi
pop edi
pop esi
pop ebx
ret
loc_8126c8:
mov eax, dword ptr [esp + 014h]
and edx, 0FFh
lea edx, [edx + edx*2]
lea ecx, [esi + edx*8]
mov dword ptr [ecx + 8], eax
mov eax, edi
pop edi
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
