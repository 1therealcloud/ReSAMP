.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN18CVisibilityPlugins13GetClumpAlphaEP7RpClump:near
extern _ZN18CVisibilityPlugins13SetClumpAlphaEP7RpClumpi:near
public _ZN8CVehicle16UpdateClumpAlphaEv
public loc_6d29b0
public loc_6d29c6
.text segment byte public use32 'CODE'
_ZN8CVehicle16UpdateClumpAlphaEv:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 018h]
push eax
call near ptr _ZN18CVisibilityPlugins13GetClumpAlphaEP7RpClump
mov cl, byte ptr [esi + 042Ah]
add esp, 4
test cl, 4
je short loc_6d29b0
sub eax, 8
jns short loc_6d29c6
xor eax, eax
push eax
mov eax, dword ptr [esi + 018h]
push eax
call near ptr _ZN18CVisibilityPlugins13SetClumpAlphaEP7RpClumpi
add esp, 8
pop esi
ret
loc_6d29b0:
cmp eax, 0FFh
jge short loc_6d29c6
add eax, 010h
cmp eax, 0FFh
jle short loc_6d29c6
mov eax, 0FFh
loc_6d29c6:
push eax
mov eax, dword ptr [esi + 018h]
push eax
call near ptr _ZN18CVisibilityPlugins13SetClumpAlphaEP7RpClumpi
add esp, 8
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
