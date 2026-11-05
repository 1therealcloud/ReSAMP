.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public __rwPluginRegistrySetStaticPluginsSize
public loc_808451
public loc_808457
public loc_80845a
public loc_808468
.text segment byte public use32 'CODE'
__rwPluginRegistrySetStaticPluginsSize:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
cmp ecx, edx
jne short loc_808468
mov edx, dword ptr [eax + 8]
push esi
test edx, edx
jle short loc_808451
mov esi, dword ptr [esp + 0Ch]
cmp esi, edx
jge short loc_80845a
add ecx, esi
jmp short loc_808457
loc_808451:
mov edx, dword ptr [esp + 0Ch]
add ecx, edx
loc_808457:
mov dword ptr [eax + 8], ecx
loc_80845a:
mov dword ptr [eax + 0Ch], 1
mov eax, 1
pop esi
ret
loc_808468:
xor eax, eax
ret
db 090h,090h,090h,090h,090h
.text ends
end
