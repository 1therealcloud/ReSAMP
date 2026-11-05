.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern unk_c9bc58:byte
public _RwResourcesGetArenaUsage
public loc_8081db
public loc_8081e7
.text segment byte public use32 'CODE'
_RwResourcesGetArenaUsage:
mov ecx, dword ptr ds:[unk_c9bc58]
mov edx, dword ptr ds:[_RwEngineInstance]
mov eax, dword ptr [ecx + edx*1 + 8]
mov edx, dword ptr [ecx + edx*1 + 024h]
mov ecx, dword ptr [edx]
cmp ecx, edx
je short loc_8081e7
push esi
loc_8081db:
mov esi, dword ptr [ecx + 8]
mov ecx, dword ptr [ecx]
add eax, esi
cmp ecx, edx
jne short loc_8081db
pop esi
loc_8081e7:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
