.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z16RwTextureDestroyP9RwTexture:near
extern unk_c9ab74:byte
public _RpMatFXMaterialSetEnvMapTexture
public loc_812546
public loc_812568
public loc_81258a
public loc_812594
.text segment byte public use32 'CODE'
_RpMatFXMaterialSetEnvMapTexture:
mov eax, dword ptr ds:[unk_c9ab74]
push ebx
push ebp
mov ebp, dword ptr [esp + 0Ch]
xor bl, bl
push esi
mov edx, dword ptr [eax + ebp*1]
push edi
mov byte ptr [esp + 014h], bl
loc_812546:
mov ecx, dword ptr [esp + 014h]
mov eax, ecx
and eax, 0FFh
lea eax, [eax + eax*2]
cmp dword ptr [edx + eax*8 + 014h], 2
je short loc_812594
inc bl
cmp bl, 2
mov byte ptr [esp + 014h], bl
jb short loc_812546
xor esi, esi
loc_812568:
mov edi, dword ptr [esp + 018h]
mov edx, dword ptr [edi + 054h]
inc edx
mov dword ptr [edi + 054h], edx
mov eax, dword ptr [esi + 4]
test eax, eax
je short loc_81258a
push eax
call near ptr _Z16RwTextureDestroyP9RwTexture
add esp, 4
mov dword ptr [esi + 4], 0
loc_81258a:
mov dword ptr [esi + 4], edi
pop edi
mov eax, ebp
pop esi
pop ebp
pop ebx
ret
loc_812594:
and ecx, 0FFh
lea ecx, [ecx + ecx*2]
lea esi, [edx + ecx*8]
jmp short loc_812568
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
