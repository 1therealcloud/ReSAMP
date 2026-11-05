.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
public __rpWorldForAllGlobalLights
public loc_74ef2e
public loc_74ef42
public loc_74ef48
.text segment byte public use32 'CODE'
__rpWorldForAllGlobalLights:
mov eax, dword ptr ds:[_RwEngineInstance]
push ebx
push ebp
push esi
mov eax, dword ptr [eax + 4]
push edi
lea edi, [eax + 03Ch]
mov eax, dword ptr [eax + 03Ch]
cmp eax, edi
je short loc_74ef48
mov ebx, dword ptr [esp + 018h]
mov ebp, dword ptr [esp + 014h]
loc_74ef2e:
mov esi, dword ptr [eax]
lea ecx, [eax - 034h]
test ecx, ecx
je short loc_74ef42
push ebx
push ecx
call ebp
add esp, 8
test eax, eax
je short loc_74ef48
loc_74ef42:
cmp esi, edi
mov eax, esi
jne short loc_74ef2e
loc_74ef48:
pop edi
pop esi
pop ebp
mov eax, 1
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
