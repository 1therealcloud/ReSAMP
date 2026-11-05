.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public __rwD3D9ConvertToTriList
public loc_756864
public loc_75689f
public loc_7568b8
public loc_7568c6
public loc_7568dc
public loc_7568e8
public loc_75691b
public loc_75692e
public loc_75693c
public loc_756951
.text segment byte public use32 'CODE'
__rwD3D9ConvertToTriList:
push ecx
mov eax, dword ptr [esp + 010h]
push ebx
push esi
push edi
mov edi, dword ptr [esp + 020h]
lea ecx, [eax - 2]
xor edx, edx
xor eax, eax
test edi, edi
mov dword ptr [esp + 0Ch], ecx
mov dword ptr [esp + 01Ch], edx
je near ptr loc_7568dc
test ecx, ecx
jbe near ptr loc_756951
mov edx, dword ptr [esp + 018h]
mov esi, dword ptr [esp + 014h]
push ebp
loc_756864:
mov cx, word ptr [edx]
mov bp, word ptr [edx + 2]
cmp cx, bp
je short loc_7568c6
mov bx, word ptr [edx + 4]
cmp cx, bx
je short loc_7568c6
cmp bp, bx
je short loc_7568c6
sub ecx, edi
test al, 1
je short loc_75689f
mov word ptr [esi + 4], cx
mov cx, word ptr [edx + 2]
sub cx, di
mov word ptr [esi + 2], cx
mov cx, word ptr [edx + 4]
sub cx, di
mov word ptr [esi], cx
jmp short loc_7568b8
loc_75689f:
mov word ptr [esi], cx
mov cx, word ptr [edx + 2]
sub cx, di
mov word ptr [esi + 2], cx
mov cx, word ptr [edx + 4]
sub cx, di
mov word ptr [esi + 4], cx
loc_7568b8:
mov ecx, dword ptr [esp + 020h]
add esi, 6
add ecx, 3
mov dword ptr [esp + 020h], ecx
loc_7568c6:
mov ecx, dword ptr [esp + 010h]
add edx, 2
inc eax
cmp eax, ecx
jb short loc_756864
mov eax, dword ptr [esp + 020h]
pop ebp
pop edi
pop esi
pop ebx
pop ecx
ret
loc_7568dc:
test ecx, ecx
jbe short loc_756951
mov ecx, dword ptr [esp + 018h]
mov edx, dword ptr [esp + 014h]
loc_7568e8:
mov si, word ptr [ecx]
mov bx, word ptr [ecx + 2]
cmp si, bx
je short loc_75693c
mov di, word ptr [ecx + 4]
cmp si, di
je short loc_75693c
cmp bx, di
je short loc_75693c
test al, 1
je short loc_75691b
mov word ptr [edx + 4], si
mov si, word ptr [ecx + 2]
mov word ptr [edx + 2], si
mov si, word ptr [ecx + 4]
mov word ptr [edx], si
jmp short loc_75692e
loc_75691b:
mov word ptr [edx], si
mov si, word ptr [ecx + 2]
mov word ptr [edx + 2], si
mov si, word ptr [ecx + 4]
mov word ptr [edx + 4], si
loc_75692e:
mov esi, dword ptr [esp + 01Ch]
add edx, 6
add esi, 3
mov dword ptr [esp + 01Ch], esi
loc_75693c:
mov esi, dword ptr [esp + 0Ch]
add ecx, 2
inc eax
cmp eax, esi
jb short loc_7568e8
mov eax, dword ptr [esp + 01Ch]
pop edi
pop esi
pop ebx
pop ecx
ret
loc_756951:
pop edi
pop esi
mov eax, edx
pop ebx
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
