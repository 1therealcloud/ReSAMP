.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern Camera:byte
extern _Z14RwRasterCreateiiii:near
extern _Z15RwRasterDestroyP8RwRaster:near
extern _ZN4Fx_c12GetFxQualityEv:near
extern _ZN8CMirrors7pBufferE:byte
extern _ZN8CMirrors8pZBufferE:byte
extern g_fx:byte
public _ZN8CMirrors12CreateBufferEv
public loc_72311d
public loc_72314e
public loc_72314f
.text segment byte public use32 'CODE'
_ZN8CMirrors12CreateBufferEv:
mov eax, dword ptr ds:[_ZN8CMirrors7pBufferE]
test eax, eax
jne near ptr loc_72314f
mov eax, dword ptr ds:[Camera]
mov ecx, dword ptr [eax + 060h]
push esi
mov esi, dword ptr [ecx + 014h]
mov ecx, offset g_fx
call near ptr _ZN4Fx_c12GetFxQualityEv
cmp eax, 1
jl short loc_72311d
push 5
push esi
push 0200h
push 0400h
call near ptr _Z14RwRasterCreateiiii
add esp, 010h
test eax, eax
mov dword ptr ds:[_ZN8CMirrors7pBufferE], eax
je short loc_72311d
push 1
push esi
push 0200h
push 0400h
call near ptr _Z14RwRasterCreateiiii
add esp, 010h
test eax, eax
mov dword ptr ds:[_ZN8CMirrors8pZBufferE], eax
jne short loc_72314e
mov edx, dword ptr ds:[_ZN8CMirrors7pBufferE]
push edx
call near ptr _Z15RwRasterDestroyP8RwRaster
add esp, 4
mov dword ptr ds:[_ZN8CMirrors7pBufferE], 0
loc_72311d:
push 5
push esi
push 0100h
push 0200h
call near ptr _Z14RwRasterCreateiiii
push 1
push esi
push 0100h
push 0200h
mov dword ptr ds:[_ZN8CMirrors7pBufferE], eax
call near ptr _Z14RwRasterCreateiiii
add esp, 020h
mov dword ptr ds:[_ZN8CMirrors8pZBufferE], eax
loc_72314e:
pop esi
loc_72314f:
ret
.text ends
end
