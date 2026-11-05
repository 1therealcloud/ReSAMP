.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwStreamReadInt32:near
extern materialRightsPlugin:byte
extern materialRightsValue:byte
public __rpReadMaterialRights
public loc_74d7eb
public loc_74d808
.text segment byte public use32 'CODE'
__rpReadMaterialRights:
push esi
mov esi, dword ptr [esp + 8]
push 4
push offset materialRightsPlugin
push esi
call near ptr _RwStreamReadInt32
add esp, 0Ch
test eax, eax
jne short loc_74d7eb
pop esi
ret
loc_74d7eb:
cmp dword ptr [esp + 0Ch], 8
jne short loc_74d808
push 4
push offset materialRightsValue
push esi
call near ptr _RwStreamReadInt32
add esp, 0Ch
test eax, eax
jne short loc_74d808
pop esi
ret
loc_74d808:
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h
.text ends
end
