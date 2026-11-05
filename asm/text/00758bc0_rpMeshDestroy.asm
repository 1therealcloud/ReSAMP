.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
public __rpMeshDestroy
public loc_758be5
public loc_758bf4
.text segment byte public use32 'CODE'
__rpMeshDestroy:
mov eax, dword ptr [esp + 4]
cmp dword ptr [eax], 0
jne short loc_758be5
cmp word ptr [eax + 4], 0
jne short loc_758be5
cmp word ptr [eax + 6], 0
jne short loc_758be5
mov ecx, dword ptr [eax + 8]
test ecx, ecx
jne short loc_758be5
mov ecx, dword ptr [eax + 0Ch]
test ecx, ecx
je short loc_758bf4
loc_758be5:
push eax
mov eax, dword ptr ds:[_RwEngineInstance]
call dword ptr [eax + 0138h]
add esp, 4
loc_758bf4:
mov eax, 1
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
