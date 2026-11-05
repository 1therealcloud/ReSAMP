.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z16RwTextureDestroyP9RwTexture:near
extern _ZN10CMemoryMgr4FreeEPv:near
extern _sub_4C54E0:near
public _ZN9C2dEffect8ShutdownEv
public loc_4c57f0
public loc_4c5806
public loc_4c581d
public loc_4c5830
.text segment byte public use32 'CODE'
_ZN9C2dEffect8ShutdownEv:
push ebx
push esi
mov esi, ecx
mov al, byte ptr [esi + 0Ch]
xor ebx, ebx
db 03Ah,0C3h ; cmp al, bl
jne short loc_4c5806
mov eax, dword ptr [esi + 030h]
cmp eax, ebx
je short loc_4c57f0
push eax
call near ptr _Z16RwTextureDestroyP9RwTexture
add esp, 4
mov dword ptr [esi + 030h], ebx
loc_4c57f0:
mov eax, dword ptr [esi + 034h]
cmp eax, ebx
je short loc_4c5830
push eax
call near ptr _Z16RwTextureDestroyP9RwTexture
add esp, 4
mov dword ptr [esi + 034h], ebx
pop esi
pop ebx
ret
loc_4c5806:
cmp al, 7
jne short loc_4c5830
mov eax, dword ptr [esi + 028h]
cmp eax, ebx
je short loc_4c581d
push eax
call near ptr _ZN10CMemoryMgr4FreeEPv
add esp, 4
mov dword ptr [esi + 028h], ebx
loc_4c581d:
mov eax, dword ptr [esi + 02Ch]
cmp eax, ebx
je short loc_4c5830
push eax
call near ptr _sub_4C54E0
mov dword ptr [esi + 02Ch], ebx
add esp, 4
loc_4c5830:
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
