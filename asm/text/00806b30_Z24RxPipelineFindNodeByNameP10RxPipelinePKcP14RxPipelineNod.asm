.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
public _Z24RxPipelineFindNodeByNameP10RxPipelinePKcP14RxPipelineNodePi
public loc_806b5a
public loc_806b66
public loc_806b6a
public loc_806b6e
public loc_806b8b
public loc_806b93
public loc_806ba1
public loc_806ba8
public loc_806bb7
.text segment byte public use32 'CODE'
_Z24RxPipelineFindNodeByNameP10RxPipelinePKcP14RxPipelineNodePi:
push ebx
mov ebx, dword ptr [esp + 8]
push ebp
push esi
test ebx, ebx
push edi
je short loc_806b93
mov ebp, dword ptr [esp + 018h]
test ebp, ebp
je short loc_806b93
mov esi, dword ptr [ebx + 4]
test esi, esi
je short loc_806b93
mov eax, dword ptr [esp + 01Ch]
mov edi, dword ptr [ebx + 8]
test eax, eax
je short loc_806b6a
cmp edi, eax
je short loc_806b66
loc_806b5a:
test esi, esi
jle short loc_806b66
add edi, 028h
dec esi
cmp edi, eax
jne short loc_806b5a
loc_806b66:
add edi, 028h
dec esi
loc_806b6a:
test esi, esi
jle short loc_806b93
loc_806b6e:
mov eax, dword ptr [edi]
test eax, eax
je short loc_806b8b
mov eax, dword ptr [eax]
mov ecx, dword ptr ds:[_RwEngineInstance]
push ebp
push eax
call dword ptr [ecx + 0114h]
add esp, 8
test eax, eax
je short loc_806ba8
loc_806b8b:
add edi, 028h
dec esi
test esi, esi
jg short loc_806b6e
loc_806b93:
mov eax, dword ptr [esp + 020h]
test eax, eax
je short loc_806ba1
mov dword ptr [eax], 0FFFFFFFFh
loc_806ba1:
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
ret
loc_806ba8:
mov eax, dword ptr [esp + 020h]
test eax, eax
je short loc_806bb7
mov edx, dword ptr [ebx + 4]
sub edx, esi
mov dword ptr [eax], edx
loc_806bb7:
mov eax, edi
pop edi
pop esi
pop ebp
pop ebx
ret
db 090h,090h
.text ends
end
