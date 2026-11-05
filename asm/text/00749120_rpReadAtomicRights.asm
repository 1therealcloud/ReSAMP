.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwStreamReadInt32:near
extern atomicRightsPlugin:byte
extern atomicRightsValue:byte
public __rpReadAtomicRights
public loc_74913b
public loc_749158
.text segment byte public use32 'CODE'
__rpReadAtomicRights:
push esi
mov esi, dword ptr [esp + 8]
push 4
push offset atomicRightsPlugin
push esi
call near ptr _RwStreamReadInt32
add esp, 0Ch
test eax, eax
jne short loc_74913b
pop esi
ret
loc_74913b:
cmp dword ptr [esp + 0Ch], 8
jne short loc_749158
push 4
push offset atomicRightsValue
push esi
call near ptr _RwStreamReadInt32
add esp, 0Ch
test eax, eax
jne short loc_749158
pop esi
ret
loc_749158:
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h
.text ends
end
