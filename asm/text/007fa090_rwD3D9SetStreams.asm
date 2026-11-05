.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __RwD3DDevice:byte
extern unk_c97bd8:byte
extern unk_c97bdc:byte
public __rwD3D9SetStreams
public loc_7fa0ae
public loc_7fa0c7
public loc_7fa0ee
public loc_7fa10c
public loc_7fa11d
public loc_7fa12d
public loc_7fa147
public loc_7fa173
public loc_7fa1a1
public loc_7fa1a5
.text segment byte public use32 'CODE'
__rwD3D9SetStreams:
mov eax, dword ptr [esp + 8]
push ebx
push ebp
push esi
mov ebp, offset unk_c97bd8
xor ebx, ebx
push edi
mov edi, ebp
test eax, eax
mov eax, dword ptr [esp + 014h]
jne short loc_7fa11d
lea esi, [eax + 8]
sub ebp, eax
loc_7fa0ae:
mov eax, dword ptr [esi - 8]
xor ecx, ecx
cmp eax, ecx
je short loc_7fa0ee
cmp dword ptr [edi], eax
jne short loc_7fa0c7
cmp dword ptr [edi + 4], ecx
jne short loc_7fa0c7
mov edx, dword ptr [esi + ebp*1]
cmp edx, dword ptr [esi]
je short loc_7fa10c
loc_7fa0c7:
mov edx, dword ptr ds:[__RwD3DDevice]
mov dword ptr [edi], eax
mov dword ptr [edi + 4], ecx
mov ecx, dword ptr [esi]
mov dword ptr [esi + ebp*1], ecx
mov ecx, dword ptr [edx]
mov edx, dword ptr [esi]
push edx
push 0
push eax
mov eax, dword ptr ds:[__RwD3DDevice]
push ebx
push eax
call dword ptr [ecx + 0190h]
jmp short loc_7fa10c
loc_7fa0ee:
cmp dword ptr [edi], ecx
je short loc_7fa10c
mov eax, dword ptr ds:[__RwD3DDevice]
push ecx
push ecx
mov dword ptr [edi], ecx
mov dword ptr [edi + 4], ecx
mov dword ptr [esi + ebp*1], ecx
mov edx, dword ptr [eax]
push ecx
push ebx
push eax
call dword ptr [edx + 0190h]
loc_7fa10c:
inc ebx
add esi, 010h
add edi, 010h
cmp ebx, 2
jb short loc_7fa0ae
pop edi
pop esi
pop ebp
pop ebx
ret
loc_7fa11d:
mov ecx, offset unk_c97bdc
sub ebp, eax
sub ecx, eax
lea esi, [eax + 4]
mov dword ptr [esp + 014h], ecx
loc_7fa12d:
mov eax, dword ptr [esi - 4]
test eax, eax
je short loc_7fa173
cmp dword ptr [edi], eax
jne short loc_7fa147
mov edx, dword ptr [esi + ebp*1]
cmp edx, dword ptr [esi]
jne short loc_7fa147
mov edx, dword ptr [ecx + esi*1]
cmp edx, dword ptr [esi + 4]
je short loc_7fa1a5
loc_7fa147:
mov dword ptr [edi], eax
mov edx, dword ptr [esi]
mov dword ptr [esi + ebp*1], edx
mov edx, dword ptr [esi + 4]
mov dword ptr [ecx + esi*1], edx
mov ecx, dword ptr ds:[__RwD3DDevice]
mov edx, dword ptr [ecx]
mov ecx, dword ptr [esi + 4]
push ecx
mov ecx, dword ptr [esi]
push ecx
push eax
mov eax, dword ptr ds:[__RwD3DDevice]
push ebx
push eax
call dword ptr [edx + 0190h]
jmp short loc_7fa1a1
loc_7fa173:
cmp dword ptr [edi], 0
je short loc_7fa1a5
mov eax, dword ptr ds:[__RwD3DDevice]
push 0
push 0
mov dword ptr [edi], 0
mov dword ptr [esi + ebp*1], 0
mov dword ptr [ecx + esi*1], 0
mov ecx, dword ptr [eax]
push 0
push ebx
push eax
call dword ptr [ecx + 0190h]
loc_7fa1a1:
mov ecx, dword ptr [esp + 014h]
loc_7fa1a5:
inc ebx
add esi, 010h
add edi, 010h
cmp ebx, 2
jb near ptr loc_7fa12d
pop edi
pop esi
pop ebp
pop ebx
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
