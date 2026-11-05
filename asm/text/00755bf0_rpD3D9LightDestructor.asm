.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern unk_c926b0:byte
extern unk_c926b8:byte
extern unk_c926bc:byte
extern unk_c926c0:byte
extern unk_c926c4:byte
public __rpD3D9LightDestructor
public loc_755c61
public loc_755c9c
public loc_755cb0
public loc_755cb5
public loc_755cd0
.text segment byte public use32 'CODE'
__rpD3D9LightDestructor:
push ebx
push esi
mov esi, dword ptr [esp + 0Ch]
xor ebx, ebx
cmp esi, ebx
push edi
je near ptr loc_755cd0
mov eax, dword ptr ds:[unk_c926b0]
lea edi, [eax + esi*1]
mov eax, dword ptr [eax + esi*1]
cmp eax, ebx
jl near ptr loc_755cd0
mov ecx, dword ptr ds:[unk_c926c0]
lea edx, [ecx - 1]
mov ecx, dword ptr ds:[unk_c926b8]
cmp ecx, edx
jl short loc_755c61
mov eax, dword ptr ds:[unk_c926c4]
mov dword ptr ds:[unk_c926b8], ebx
cmp eax, ebx
mov dword ptr ds:[unk_c926bc], ebx
mov dword ptr ds:[unk_c926c0], ebx
je near ptr loc_755cd0
push eax
mov eax, dword ptr ds:[_RwEngineInstance]
call dword ptr [eax + 0138h]
add esp, 4
mov eax, esi
mov dword ptr ds:[unk_c926c4], ebx
pop edi
pop esi
pop ebx
ret
loc_755c61:
mov eax, dword ptr ds:[unk_c926bc]
cmp ecx, eax
jl short loc_755cb5
mov ecx, dword ptr ds:[unk_c926c4]
add eax, 0100h
cmp ecx, ebx
mov dword ptr ds:[unk_c926bc], eax
push 0103050Dh
jne short loc_755c9c
mov edx, dword ptr ds:[_RwEngineInstance]
lea ecx, [eax*4]
push ecx
call dword ptr [edx + 0134h]
add esp, 8
jmp short loc_755cb0
loc_755c9c:
shl eax, 2
push eax
push ecx
mov ecx, dword ptr ds:[_RwEngineInstance]
call dword ptr [ecx + 013Ch]
add esp, 0Ch
loc_755cb0:
mov dword ptr ds:[unk_c926c4], eax
loc_755cb5:
mov eax, dword ptr ds:[unk_c926c4]
mov ecx, dword ptr ds:[unk_c926b8]
mov edx, dword ptr [edi]
mov dword ptr [eax + ecx*4], edx
mov eax, dword ptr ds:[unk_c926b8]
inc eax
mov dword ptr ds:[unk_c926b8], eax
loc_755cd0:
mov eax, esi
pop edi
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
