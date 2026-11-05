.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _StalacTiteAlloc:near
extern _Z10RwErrorSetP7RwError:near
extern _Z8_rwerroriz:near
public __TraceClusterScopes
public loc_80f98e
public loc_80f99b
public loc_80f9ab
public loc_80f9ad
public loc_80f9d5
public loc_80f9d7
public loc_80f9ed
public loc_80f9fa
public loc_80fa0b
public loc_80fa49
public loc_80fa54
public loc_80fa56
public loc_80fa81
public loc_80fa92
public loc_80fab9
public loc_80fac7
public loc_80fad0
public loc_80fad7
public loc_80fae0
public loc_80faed
public loc_80faf6
public loc_80fb02
public loc_80fb0c
public loc_80fb17
public loc_80fb3f
public loc_80fb43
public loc_80fb53
public loc_80fb73
.text segment byte public use32 'CODE'
__TraceClusterScopes:
sub esp, 01Ch
mov eax, dword ptr [esp + 020h]
push ebx
push ebp
push esi
mov ecx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
push edi
mov dword ptr [esp + 020h], ecx
lea edx, [eax + 01Ch]
xor ebp, ebp
mov dword ptr [esp + 010h], edx
loc_80f98e:
mov eax, dword ptr [edx]
xor edi, edi
mov ecx, dword ptr [eax + 8]
cmp dword ptr [ecx], ebp
jbe short loc_80f9fa
xor ebx, ebx
loc_80f99b:
mov eax, dword ptr [edx]
mov eax, dword ptr [eax + 8]
cmp edi, dword ptr [eax]
jae short loc_80f9ab
mov esi, dword ptr [eax + 0Ch]
add esi, ebx
jmp short loc_80f9ad
loc_80f9ab:
xor esi, esi
loc_80f9ad:
cmp dword ptr [esi + 0Ch], ebp
jne short loc_80f9ed
push 010h
call near ptr _StalacTiteAlloc
add esp, 4
cmp eax, ebp
je short loc_80f9d5
mov ecx, dword ptr [esp + 034h]
mov dword ptr [eax + 4], ebp
mov dword ptr [eax], ebp
mov dword ptr [eax + 0Ch], ebp
mov edx, dword ptr [ecx]
mov dword ptr [eax + 8], edx
mov dword ptr [ecx], eax
jmp short loc_80f9d7
loc_80f9d5:
xor eax, eax
loc_80f9d7:
cmp eax, ebp
mov dword ptr [esi + 0Ch], eax
je near ptr loc_80fb73
mov ecx, dword ptr [eax]
mov edx, dword ptr [esp + 010h]
mov dword ptr [esi + 010h], ecx
mov dword ptr [eax], esi
loc_80f9ed:
mov eax, dword ptr [edx]
inc edi
add ebx, 024h
mov ecx, dword ptr [eax + 8]
cmp edi, dword ptr [ecx]
jb short loc_80f99b
loc_80f9fa:
mov eax, dword ptr [edx - 018h]
xor ecx, ecx
cmp eax, ebp
mov dword ptr [esp + 01Ch], ecx
jbe near ptr loc_80fb53
loc_80fa0b:
mov eax, dword ptr [edx - 014h]
mov eax, dword ptr [eax + ecx*4]
cmp eax, -1
je near ptr loc_80fb43
lea edx, [eax + eax*4]
mov eax, dword ptr [esp + 030h]
xor esi, esi
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 018h], esi
lea eax, [eax + edx*8]
mov dword ptr [esp + 024h], eax
mov edx, dword ptr [eax + 01Ch]
mov eax, dword ptr [edx + 8]
mov edx, dword ptr [eax]
cmp edx, ebp
jbe near ptr loc_80fb3f
cmp esi, edx
mov dword ptr [esp + 014h], ebp
jae short loc_80fa54
loc_80fa49:
mov edi, dword ptr [eax + 0Ch]
mov eax, dword ptr [esp + 014h]
add edi, eax
jmp short loc_80fa56
loc_80fa54:
xor edi, edi
loc_80fa56:
cmp dword ptr [edi + 4], ebp
je near ptr loc_80fb17
mov eax, dword ptr [esp + 010h]
mov edx, dword ptr [eax]
mov eax, dword ptr [edx + 8]
mov esi, dword ptr [eax]
cmp esi, ebp
je near ptr loc_80fb17
mov eax, dword ptr [eax + 0Ch]
xor edx, edx
cmp esi, ebp
jbe near ptr loc_80fb17
mov ebx, dword ptr [edi]
loc_80fa81:
cmp dword ptr [eax], ebx
je short loc_80fa92
add eax, 024h
inc edx
cmp edx, esi
jb short loc_80fa81
jmp near ptr loc_80fb17
loc_80fa92:
mov esi, dword ptr [eax + 018h]
mov edx, 1
shl edx, cl
db 085h,0F2h ; test edx, esi
je short loc_80fb17
mov edx, dword ptr [edi + 0Ch]
cmp edx, ebp
jne short loc_80fab9
mov edx, dword ptr [eax + 0Ch]
mov esi, dword ptr [edx]
mov dword ptr [edi + 010h], esi
mov dword ptr [edx], edi
mov eax, dword ptr [eax + 0Ch]
mov dword ptr [edi + 0Ch], eax
jmp short loc_80fb17
loc_80fab9:
mov esi, dword ptr [edx + 0Ch]
mov ebx, dword ptr [esp + 034h]
mov eax, dword ptr [eax + 0Ch]
cmp esi, ebp
je short loc_80fad0
loc_80fac7:
mov edx, esi
mov esi, dword ptr [edx + 0Ch]
cmp esi, ebp
jne short loc_80fac7
loc_80fad0:
mov esi, dword ptr [eax + 0Ch]
cmp esi, ebp
je short loc_80fae0
loc_80fad7:
mov eax, esi
mov esi, dword ptr [eax + 0Ch]
cmp esi, ebp
jne short loc_80fad7
loc_80fae0:
cmp edx, eax
je short loc_80fb17
mov edi, dword ptr [edx + 4]
mov esi, edx
cmp edi, ebp
je short loc_80faf6
loc_80faed:
mov esi, edi
mov edi, dword ptr [esi + 4]
cmp edi, ebp
jne short loc_80faed
loc_80faf6:
mov dword ptr [esi + 4], eax
mov dword ptr [eax + 0Ch], edx
mov edx, dword ptr [ebx]
cmp edx, eax
je short loc_80fb0c
loc_80fb02:
lea ebx, [edx + 8]
mov edx, dword ptr [edx + 8]
cmp edx, eax
jne short loc_80fb02
loc_80fb0c:
mov ecx, dword ptr [ebx]
mov edx, dword ptr [ecx + 8]
mov ecx, dword ptr [esp + 01Ch]
mov dword ptr [ebx], edx
loc_80fb17:
mov eax, dword ptr [esp + 024h]
mov esi, dword ptr [esp + 018h]
mov ebx, dword ptr [esp + 014h]
inc esi
mov edx, dword ptr [eax + 01Ch]
add ebx, 024h
mov dword ptr [esp + 018h], esi
mov dword ptr [esp + 014h], ebx
mov eax, dword ptr [edx + 8]
mov edx, dword ptr [eax]
cmp esi, edx
jb near ptr loc_80fa49
loc_80fb3f:
mov edx, dword ptr [esp + 010h]
loc_80fb43:
mov eax, dword ptr [edx - 018h]
inc ecx
cmp ecx, eax
mov dword ptr [esp + 01Ch], ecx
jb near ptr loc_80fa0b
loc_80fb53:
mov eax, dword ptr [esp + 020h]
add edx, 028h
dec eax
mov dword ptr [esp + 010h], edx
mov dword ptr [esp + 020h], eax
jne near ptr loc_80f98e
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
add esp, 01Ch
ret
loc_80fb73:
push 020h
mov dword ptr [esp + 028h], 1
call near ptr _Z8_rwerroriz
mov dword ptr [esp + 02Ch], eax
lea eax, [esp + 028h]
push eax
call near ptr _Z10RwErrorSetP7RwError
add esp, 8
mov eax, 020h
pop edi
pop esi
pop ebp
pop ebx
add esp, 01Ch
ret
.text ends
end
