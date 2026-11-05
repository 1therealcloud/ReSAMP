.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwFreeListPurge:near
extern unk_c9a604:byte
public _RwFreeListPurgeAllFreeLists
public loc_801fa2
public loc_801fb4
public loc_801fbe
.text segment byte public use32 'CODE'
_RwFreeListPurgeAllFreeLists:
push esi
mov esi, dword ptr ds:[unk_c9a604]
push edi
xor edi, edi
cmp esi, offset unk_c9a604
je short loc_801fbe
loc_801fa2:
lea eax, [esi - 01Ch]
push eax
call near ptr _RwFreeListPurge
add esp, 4
test eax, eax
jle short loc_801fb4
add edi, eax
loc_801fb4:
mov esi, dword ptr [esi]
cmp esi, offset unk_c9a604
jne short loc_801fa2
loc_801fbe:
mov eax, edi
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
