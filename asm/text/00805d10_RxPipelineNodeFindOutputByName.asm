.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
public _RxPipelineNodeFindOutputByName
public loc_805d36
public loc_805d55
public loc_805d5c
.text segment byte public use32 'CODE'
_RxPipelineNodeFindOutputByName:
mov eax, dword ptr [esp + 4]
push ebx
push ebp
push esi
test eax, eax
push edi
je short loc_805d55
mov eax, dword ptr [eax]
test eax, eax
je short loc_805d55
mov ebp, dword ptr [esp + 018h]
test ebp, ebp
je short loc_805d55
mov ebx, dword ptr [eax + 02Ch]
mov edi, dword ptr [eax + 030h]
xor esi, esi
test ebx, ebx
jle short loc_805d55
loc_805d36:
mov eax, dword ptr [edi]
mov ecx, dword ptr ds:[_RwEngineInstance]
push ebp
push eax
call dword ptr [ecx + 0114h]
add esp, 8
test eax, eax
je short loc_805d5c
inc esi
add edi, 0Ch
cmp esi, ebx
jl short loc_805d36
loc_805d55:
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
ret
loc_805d5c:
mov edx, dword ptr [esp + 014h]
pop edi
mov eax, dword ptr [edx + 8]
lea eax, [eax + esi*4]
pop esi
pop ebp
pop ebx
ret
db 090h,090h,090h,090h,090h
.text ends
end
