.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z16RwTextureDestroyP9RwTexture:near
extern _ZN8CCoronas10SunScreenXE:byte
extern gpCoronaTexture:byte
public _ZN8CCoronas8ShutdownEv
public loc_6fab06
public loc_6fab1b
.text segment byte public use32 'CODE'
_ZN8CCoronas8ShutdownEv:
push esi
mov esi, offset gpCoronaTexture
loc_6fab06:
mov eax, dword ptr [esi]
test eax, eax
je short loc_6fab1b
push eax
call near ptr _Z16RwTextureDestroyP9RwTexture
add esp, 4
mov dword ptr [esi], 0
loc_6fab1b:
add esi, 4
cmp esi, offset _ZN8CCoronas10SunScreenXE
jl short loc_6fab06
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
