.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__DeleteCriticalSection@4:byte
extern __locktable:byte
extern _free:near
extern unk_8e32e0:byte
public __mtdeletelocks
public loc_82accb
public loc_82ace4
public loc_82acf5
public loc_82ad04
.text segment byte public use32 'CODE'
__mtdeletelocks:
push ebx
mov ebx, dword ptr ds:[__imp__DeleteCriticalSection@4]
push esi
mov esi, offset __locktable
push edi
loc_82accb:
mov edi, dword ptr [esi]
test edi, edi
je short loc_82ace4
cmp dword ptr [esi + 4], 1
je short loc_82ace4
push edi
call ebx
push edi
call near ptr _free
and dword ptr [esi], 0
pop ecx
loc_82ace4:
add esi, 8
cmp esi, offset unk_8e32e0
jl short loc_82accb
mov esi, offset __locktable
pop edi
loc_82acf5:
mov eax, dword ptr [esi]
test eax, eax
je short loc_82ad04
cmp dword ptr [esi + 4], 1
jne short loc_82ad04
push eax
call ebx
loc_82ad04:
add esi, 8
cmp esi, offset unk_8e32e0
jl short loc_82acf5
pop esi
pop ebx
ret
.text ends
end
