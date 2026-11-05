.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z10RxHeapFreeP6RxHeapPv:near
extern unk_c9a6b0:byte
public sub_80ee30
public loc_80ee6e
public loc_80ee70
public loc_80ee86
public loc_80ee92
public loc_80ee9a
public loc_80eef3
public loc_80eef7
public loc_80ef18
public loc_80ef2b
public loc_80ef4d
public loc_80ef5b
public loc_80ef8e
.text segment byte public use32 'CODE'
sub_80ee30:
mov eax, dword ptr [esp + 4]
sub esp, 8
cmp dword ptr [eax + 010h], 1
jle near ptr loc_80ef8e
push ebx
mov ebx, dword ptr [eax + 014h]
push ebp
mov ebp, dword ptr [esp + 018h]
xor ecx, ecx
push esi
mov eax, dword ptr [ebp + 014h]
push edi
mov dword ptr [esp + 020h], eax
mov eax, dword ptr [ebp + 018h]
cmp eax, ecx
mov dword ptr [esp + 010h], ebx
mov dword ptr [esp + 014h], ecx
jbe near ptr loc_80ef18
mov dword ptr [esp + 01Ch], ecx
jmp short loc_80ee70
loc_80ee6e:
xor ecx, ecx
loc_80ee70:
mov edx, dword ptr [ebp + 01Ch]
mov edi, dword ptr [esp + 01Ch]
xor eax, eax
add edx, edi
mov ax, word ptr [ebx + 2]
test eax, eax
jbe short loc_80ee9a
lea edi, [ebx + 028h]
loc_80ee86:
mov esi, dword ptr [edi]
test esi, esi
je short loc_80ee92
mov esi, dword ptr [esi]
cmp esi, dword ptr [edx]
je short loc_80ee9a
loc_80ee92:
inc ecx
add edi, 01Ch
cmp ecx, eax
jb short loc_80ee86
loc_80ee9a:
cmp ecx, eax
je short loc_80eef7
lea eax, [ecx*8]
sub eax, ecx
lea ebx, [ebx + eax*4]
mov eax, dword ptr [ebx + 018h]
test eax, eax
je short loc_80eef3
mov eax, dword ptr [edx + 8]
lea esi, [ebx + 014h]
lea ecx, [eax*8]
sub ecx, eax
mov eax, dword ptr [esp + 020h]
lea edi, [eax + ecx*4 + 014h]
mov ecx, 7
rep movsd
mov ecx, dword ptr [ebp + 8]
mov eax, dword ptr [edx + 8]
mov edx, dword ptr [ecx + 0Ch]
lea ecx, [eax*8]
sub ecx, eax
mov edx, dword ptr [edx + eax*4]
mov eax, dword ptr [esp + 020h]
mov dword ptr [eax + ecx*4 + 028h], edx
mov dword ptr [ebx + 018h], 0
loc_80eef3:
mov ebx, dword ptr [esp + 010h]
loc_80eef7:
mov eax, dword ptr [esp + 014h]
mov edx, dword ptr [esp + 01Ch]
mov ecx, dword ptr [ebp + 018h]
inc eax
add edx, 0Ch
cmp eax, ecx
mov dword ptr [esp + 014h], eax
mov dword ptr [esp + 01Ch], edx
jb near ptr loc_80ee6e
xor ecx, ecx
loc_80ef18:
mov edx, dword ptr [ebx + 4]
xor edi, edi
lea esi, [ebx + 014h]
mov dword ptr [edx + 010h], 1
mov di, word ptr [ebx + 2]
loc_80ef2b:
cmp dword ptr [esi + 014h], ecx
je short loc_80ef5b
mov eax, dword ptr [esi + 4]
cmp eax, ecx
je short loc_80ef4d
test byte ptr [esi], 2
jne short loc_80ef4d
push eax
mov eax, dword ptr ds:[unk_c9a6b0]
push eax
call near ptr _Z10RxHeapFreeP6RxHeapPv
add esp, 8
xor ecx, ecx
loc_80ef4d:
mov dword ptr [esi], ecx
mov dword ptr [esi + 4], ecx
mov dword ptr [esi + 0Ch], ecx
mov dword ptr [esi + 010h], ecx
mov dword ptr [esi + 014h], ecx
loc_80ef5b:
add esi, 01Ch
dec edi
jne short loc_80ef2b
mov eax, dword ptr [esp + 020h]
mov word ptr [ebx], cx
mov ecx, dword ptr [ebp + 8]
pop edi
pop esi
mov edx, dword ptr [ecx + 0Ch]
mov dword ptr [eax + 010h], edx
mov ecx, dword ptr [ebp + 8]
mov edx, dword ptr [ecx + 018h]
mov dword ptr [eax + 8], edx
mov ecx, dword ptr [ebp + 8]
mov edx, dword ptr [ecx + 010h]
mov dword ptr [eax + 0Ch], edx
mov dword ptr [ebp + 010h], 3
pop ebp
pop ebx
loc_80ef8e:
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
