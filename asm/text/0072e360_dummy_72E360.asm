.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RpGeometryDestroy:near
extern _ZN10CMemoryMgr4FreeEPv:near
public dummy_72E360
public loc_72e370
public loc_72e382
public loc_72e38a
public loc_72e396
.text segment byte public use32 'CODE'
dummy_72E360:
mov eax, dword ptr [esi + 4]
test eax, eax
je short loc_72e396
push edi
xor edi, edi
test eax, eax
jle short loc_72e38a
mov edi, edi
loc_72e370:
mov eax, dword ptr [esi]
mov eax, dword ptr [eax + edi*4]
test eax, eax
je short loc_72e382
push eax
call near ptr _RpGeometryDestroy
add esp, 4
loc_72e382:
mov eax, dword ptr [esi + 4]
inc edi
cmp edi, eax
jl short loc_72e370
loc_72e38a:
mov ecx, dword ptr [esi]
push ecx
call near ptr _ZN10CMemoryMgr4FreeEPv
add esp, 4
pop edi
loc_72e396:
mov dword ptr [esi + 4], 0
mov eax, esi
ret
.text ends
end
