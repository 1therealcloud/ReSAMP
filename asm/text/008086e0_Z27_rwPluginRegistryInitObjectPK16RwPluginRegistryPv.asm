.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _Z27_rwPluginRegistryInitObjectPK16RwPluginRegistryPv
public loc_8086f2
public loc_80870b
public loc_808711
public loc_808718
public loc_80872d
.text segment byte public use32 'CODE'
_Z27_rwPluginRegistryInitObjectPK16RwPluginRegistryPv:
push ebx
mov ebx, dword ptr [esp + 8]
push esi
push edi
mov esi, dword ptr [ebx + 010h]
test esi, esi
je short loc_80870b
mov edi, dword ptr [esp + 014h]
loc_8086f2:
mov eax, dword ptr [esi + 4]
mov ecx, dword ptr [esi]
push eax
push ecx
push edi
call dword ptr [esi + 020h]
add esp, 0Ch
test eax, eax
je short loc_808711
mov esi, dword ptr [esi + 030h]
test esi, esi
jne short loc_8086f2
loc_80870b:
pop edi
mov eax, ebx
pop esi
pop ebx
ret
loc_808711:
mov esi, dword ptr [esi + 034h]
test esi, esi
je short loc_80872d
loc_808718:
mov edx, dword ptr [esi + 4]
mov eax, dword ptr [esi]
push edx
push eax
push edi
call dword ptr [esi + 024h]
mov esi, dword ptr [esi + 034h]
add esp, 0Ch
test esi, esi
jne short loc_808718
loc_80872d:
pop edi
pop esi
xor eax, eax
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
