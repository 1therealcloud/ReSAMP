.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z16RwTextureDestroyP9RwTexture:near
extern _ZdlPv:near
extern g_BreakablePlugin:byte
public _Z19BreakableDestructorPvii
public loc_59cdb0
public loc_59cdc3
public loc_59cdcc
public loc_59cdd6
.text segment byte public use32 'CODE'
_Z19BreakableDestructorPvii:
mov eax, dword ptr ds:[g_BreakablePlugin]
test eax, eax
push ebx
mov ebx, dword ptr [esp + 8]
push esi
mov esi, dword ptr [eax + ebx*1]
jle short loc_59cdd6
test esi, esi
je short loc_59cdd6
push edi
xor edi, edi
cmp word ptr [esi + 020h], di
jbe short loc_59cdcc
nop
loc_59cdb0:
mov eax, dword ptr [esi + 024h]
mov eax, dword ptr [eax + edi*4]
test eax, eax
je short loc_59cdc3
push eax
call near ptr _Z16RwTextureDestroyP9RwTexture
add esp, 4
loc_59cdc3:
movzx ecx, word ptr [esi + 020h]
inc edi
cmp edi, ecx
jl short loc_59cdb0
loc_59cdcc:
push esi
call near ptr _ZdlPv
add esp, 4
pop edi
loc_59cdd6:
pop esi
mov eax, ebx
pop ebx
ret
db 090h,090h,090h,090h,090h
.text ends
end
