.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwStreamReadInt32:near
extern unk_c94c14:byte
extern unk_c94c18:byte
public __rpReadWorldRights
public loc_761d7b
public loc_761d98
.text segment byte public use32 'CODE'
__rpReadWorldRights:
push esi
mov esi, dword ptr [esp + 8]
push 4
push offset unk_c94c18
push esi
call near ptr _RwStreamReadInt32
add esp, 0Ch
test eax, eax
jne short loc_761d7b
pop esi
ret
loc_761d7b:
cmp dword ptr [esp + 0Ch], 8
jne short loc_761d98
push 4
push offset unk_c94c14
push esi
call near ptr _RwStreamReadInt32
add esp, 0Ch
test eax, eax
jne short loc_761d98
pop esi
ret
loc_761d98:
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h
.text ends
end
