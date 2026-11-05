.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public __rwPluginRegistryGetSize
public loc_808b14
public loc_808b30
public loc_808b38
.text segment byte public use32 'CODE'
__rwPluginRegistryGetSize:
mov eax, dword ptr [esp + 4]
push ebx
push esi
xor ebx, ebx
mov esi, dword ptr [eax + 010h]
test esi, esi
je short loc_808b38
push edi
mov edi, dword ptr [esp + 014h]
loc_808b14:
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_808b30
mov ecx, dword ptr [esi + 4]
mov edx, dword ptr [esi]
push ecx
push edx
push edi
call eax
add esp, 0Ch
test eax, eax
jle short loc_808b30
lea ebx, [ebx + eax*1 + 0Ch]
loc_808b30:
mov esi, dword ptr [esi + 030h]
test esi, esi
jne short loc_808b14
pop edi
loc_808b38:
mov eax, ebx
pop esi
pop ebx
ret
db 090h,090h,090h
.text ends
end
