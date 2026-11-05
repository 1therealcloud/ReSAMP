.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwStreamReadInt32:near
extern unk_c94c10:byte
extern unk_c94c1c:byte
public __rpReadSectRights
public loc_761e1b
public loc_761e38
.text segment byte public use32 'CODE'
__rpReadSectRights:
push esi
mov esi, dword ptr [esp + 8]
push 4
push offset unk_c94c1c
push esi
call near ptr _RwStreamReadInt32
add esp, 0Ch
test eax, eax
jne short loc_761e1b
pop esi
ret
loc_761e1b:
cmp dword ptr [esp + 0Ch], 8
jne short loc_761e38
push 4
push offset unk_c94c10
push esi
call near ptr _RwStreamReadInt32
add esp, 0Ch
test eax, eax
jne short loc_761e38
pop esi
ret
loc_761e38:
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h
.text ends
end
