.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__CloseHandle@4:byte
extern __imp__UnmapViewOfFile@4:byte
public ?Close@CFile@D3DXCore@@QAEJXZ
public loc_781e70
public loc_781e85
public loc_781e92
.text segment byte public use32 'CODE'
?Close@CFile@D3DXCore@@QAEJXZ:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 8]
test eax, eax
push edi
je short loc_781e70
push eax
call dword ptr ds:[__imp__UnmapViewOfFile@4]
and dword ptr [esi + 8], 0
and dword ptr [esi + 0Ch], 0
loc_781e70:
mov eax, dword ptr [esi + 4]
cmp eax, -1
mov edi, dword ptr ds:[__imp__CloseHandle@4]
je short loc_781e85
push eax
call edi
or dword ptr [esi + 4], 0FFFFFFFFh
loc_781e85:
mov eax, dword ptr [esi]
cmp eax, -1
je short loc_781e92
push eax
call edi
or dword ptr [esi], 0FFFFFFFFh
loc_781e92:
pop edi
xor eax, eax
pop esi
ret
.text ends
end
