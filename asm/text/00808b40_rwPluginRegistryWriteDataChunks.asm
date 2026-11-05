.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __rwStreamWriteVersionedChunkHeader:near
public __rwPluginRegistryWriteDataChunks
public loc_808b55
public loc_808b71
public loc_808b78
public loc_808b96
public loc_808b9d
public loc_808ba8
public loc_808bf9
public loc_808c00
.text segment byte public use32 'CODE'
__rwPluginRegistryWriteDataChunks:
mov eax, dword ptr [esp + 4]
push ebx
push ebp
mov ebp, dword ptr [esp + 014h]
push esi
mov esi, dword ptr [eax + 010h]
push edi
xor edi, edi
test esi, esi
je short loc_808b78
loc_808b55:
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_808b71
mov ecx, dword ptr [esi + 4]
mov edx, dword ptr [esi]
push ecx
push edx
push ebp
call eax
add esp, 0Ch
test eax, eax
jle short loc_808b71
lea edi, [edi + eax*1 + 0Ch]
loc_808b71:
mov esi, dword ptr [esi + 030h]
test esi, esi
jne short loc_808b55
loc_808b78:
mov ebx, dword ptr [esp + 018h]
push 0FFFFh
push 036003h
push edi
push 3
push ebx
call near ptr __rwStreamWriteVersionedChunkHeader
add esp, 014h
test eax, eax
jne short loc_808b9d
loc_808b96:
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
ret
loc_808b9d:
mov eax, dword ptr [esp + 014h]
mov esi, dword ptr [eax + 010h]
test esi, esi
je short loc_808c00
loc_808ba8:
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_808bf9
mov ecx, dword ptr [esi + 010h]
test ecx, ecx
je short loc_808bf9
mov ecx, dword ptr [esi + 4]
mov edx, dword ptr [esi]
push ecx
push edx
push ebp
call eax
mov edi, eax
add esp, 0Ch
test edi, edi
jle short loc_808bf9
mov eax, dword ptr [esi + 8]
push 0FFFFh
push 036003h
push edi
push eax
push ebx
call near ptr __rwStreamWriteVersionedChunkHeader
add esp, 014h
test eax, eax
je short loc_808b96
mov ecx, dword ptr [esi + 4]
mov edx, dword ptr [esi]
push ecx
push edx
push ebp
push edi
push ebx
call dword ptr [esi + 010h]
add esp, 014h
test eax, eax
je short loc_808b96
loc_808bf9:
mov esi, dword ptr [esi + 030h]
test esi, esi
jne short loc_808ba8
loc_808c00:
mov eax, dword ptr [esp + 014h]
pop edi
pop esi
pop ebp
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
