.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _BackBufferFormats:byte
extern _FullScreenRefreshRateInHz:byte
extern __RwD3DAdapterIndex:byte
extern __RwDirect3DObject:byte
extern unk_884794:byte
public _RwD3D9EngineSetRefreshRate
public loc_7f859a
public loc_7f85b5
public loc_7f85e7
public loc_7f85ed
public loc_7f85f1
public loc_7f85f7
public loc_7f860e
.text segment byte public use32 'CODE'
_RwD3D9EngineSetRefreshRate:
mov eax, dword ptr [esp + 4]
sub esp, 010h
test eax, eax
push ebx
mov dword ptr ds:[_FullScreenRefreshRateInHz], eax
je short loc_7f860e
push esi
push edi
xor ebx, ebx
mov edi, offset _BackBufferFormats
loc_7f859a:
mov edx, dword ptr [edi]
mov eax, dword ptr ds:[__RwDirect3DObject]
push edx
mov edx, dword ptr ds:[__RwD3DAdapterIndex]
mov ecx, dword ptr [eax]
push edx
push eax
call dword ptr [ecx + 018h]
mov esi, eax
test esi, esi
je short loc_7f85f1
loc_7f85b5:
mov eax, dword ptr ds:[__RwDirect3DObject]
lea edx, [esp + 0Ch]
dec esi
push edx
mov edx, dword ptr [edi]
mov ecx, dword ptr [eax]
push esi
push edx
mov edx, dword ptr ds:[__RwD3DAdapterIndex]
push edx
push eax
call dword ptr [ecx + 01Ch]
mov eax, dword ptr [esp + 014h]
mov ecx, dword ptr ds:[_FullScreenRefreshRateInHz]
cmp eax, ecx
je short loc_7f85ed
jae short loc_7f85e7
cmp ebx, eax
jae short loc_7f85e7
mov ebx, eax
loc_7f85e7:
test esi, esi
jne short loc_7f85b5
jmp short loc_7f85f7
loc_7f85ed:
mov ebx, ecx
jmp short loc_7f85f7
loc_7f85f1:
mov ecx, dword ptr ds:[_FullScreenRefreshRateInHz]
loc_7f85f7:
add edi, 4
cmp edi, offset unk_884794
jl short loc_7f859a
cmp ecx, ebx
pop edi
pop esi
je short loc_7f860e
mov dword ptr ds:[_FullScreenRefreshRateInHz], ebx
loc_7f860e:
pop ebx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
