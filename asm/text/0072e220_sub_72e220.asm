.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RpGeometryStreamRead:near
extern _Z17RwStreamFindChunkP8RwStreamjPjS1_:near
extern unk_8d607c:byte
public sub_72e220
public loc_72e230
public loc_72e265
public loc_72e26a
.text segment byte public use32 'CODE'
sub_72e220:
push ecx
mov eax, dword ptr [edi + 4]
push esi
mov esi, dword ptr ds:[unk_8d607c]
cmp esi, eax
jge short loc_72e265
nop
loc_72e230:
lea eax, [esp + 4]
push eax
push 0
push 0Fh
push ebx
call near ptr _Z17RwStreamFindChunkP8RwStreamjPjS1_
add esp, 010h
test eax, eax
je short loc_72e26a
push ebx
call near ptr _RpGeometryStreamRead
mov ecx, dword ptr [edi]
mov dword ptr [ecx + esi*4], eax
mov edx, dword ptr [edi]
mov eax, dword ptr [edx + esi*4]
add esp, 4
test eax, eax
je short loc_72e26a
mov eax, dword ptr [edi + 4]
inc esi
cmp esi, eax
jl short loc_72e230
loc_72e265:
mov eax, edi
pop esi
pop ecx
ret
loc_72e26a:
xor eax, eax
pop esi
pop ecx
ret
db 090h
.text ends
end
