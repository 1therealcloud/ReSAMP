.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
public _SortPolygonsInTriListMesh
public loc_75d755
public loc_75d762
public loc_75d7df
public loc_75d7f9
public loc_75d805
public loc_75d914
public loc_75d93a
public loc_75d94d
public loc_75d95d
.text segment byte public use32 'CODE'
_SortPolygonsInTriListMesh:
sub esp, 020h
push ebx
push ebp
push esi
push edi
mov edi, dword ptr [esp + 034h]
mov eax, 0AAAAAAABh
mov ecx, dword ptr [edi + 4]
mov ebx, dword ptr [edi]
mul ecx
shr edx, 1
mov dword ptr [esp + 010h], edx
xor edx, edx
xor eax, eax
test ecx, ecx
jbe short loc_75d762
loc_75d755:
xor esi, esi
mov si, word ptr [ebx + eax*2]
or edx, esi
inc eax
cmp eax, ecx
jb short loc_75d755
loc_75d762:
mov eax, dword ptr ds:[_RwEngineInstance]
add edx, 01Fh
shr edx, 3
push 010502h
push edx
mov dword ptr [esp + 024h], edx
call dword ptr [eax + 0134h]
mov ebp, eax
add esp, 8
test ebp, ebp
je near ptr loc_75d95d
mov esi, dword ptr [edi + 4]
mov ecx, dword ptr ds:[_RwEngineInstance]
add esi, esi
push 010502h
push esi
call dword ptr [ecx + 0134h]
add esp, 8
mov dword ptr [esp + 02Ch], eax
test eax, eax
je near ptr loc_75d94d
mov ecx, esi
mov esi, ebx
mov edx, ecx
mov edi, eax
shr ecx, 2
rep movsd
mov ecx, edx
mov dword ptr [esp + 014h], 0
and ecx, 3
rep movsb
mov ecx, dword ptr [esp + 010h]
test ecx, ecx
jbe near ptr loc_75d93a
add eax, 2
mov dword ptr [esp + 020h], eax
loc_75d7df:
mov ecx, dword ptr [esp + 01Ch]
test ecx, ecx
je short loc_75d7f9
mov edx, ecx
xor eax, eax
mov edi, ebp
shr ecx, 2
rep stosd
mov ecx, edx
and ecx, 3
rep stosb
loc_75d7f9:
mov ecx, dword ptr [esp + 010h]
mov eax, dword ptr [esp + 020h]
mov dword ptr [esp + 018h], ecx
loc_75d805:
mov dx, word ptr [eax - 2]
mov cx, word ptr [eax + 2]
mov si, word ptr [eax]
mov edi, edx
and edi, ecx
and edi, esi
db 066h,081h,0FFh,0FFh,0FFh ; cmp di, 0xffff
je near ptr loc_75d914
and edx, 0FFFFh
mov edi, 1
mov ecx, edx
shr edx, 5
and ecx, 01Fh
shl edi, cl
lea edx, [ebp + edx*4]
mov dword ptr [esp + 028h], edx
mov edx, dword ptr [edx]
db 085h,0D7h ; test edi, edx
mov dword ptr [esp + 024h], edi
jne near ptr loc_75d914
and esi, 0FFFFh
mov edi, 1
mov ecx, esi
and ecx, 01Fh
shl edi, cl
shr esi, 5
test dword ptr [ebp + esi*4], edi
jne near ptr loc_75d914
mov di, word ptr [eax + 2]
mov esi, 1
and edi, 0FFFFh
mov ecx, edi
and ecx, 01Fh
shl esi, cl
shr edi, 5
test dword ptr [ebp + edi*4], esi
jne near ptr loc_75d914
mov ecx, dword ptr [esp + 024h]
mov esi, 1
or edx, ecx
mov ecx, dword ptr [esp + 028h]
add ebx, 2
mov dword ptr [ecx], edx
xor ecx, ecx
mov cx, word ptr [eax]
add ebx, 2
mov edx, ecx
and ecx, 01Fh
shr edx, 5
shl esi, cl
mov ecx, dword ptr [ebp + edx*4]
lea edx, [ebp + edx*4]
add ebx, 2
or ecx, esi
mov esi, 1
mov dword ptr [edx], ecx
xor ecx, ecx
mov cx, word ptr [eax + 2]
mov edx, ecx
and ecx, 01Fh
shr edx, 5
shl esi, cl
mov ecx, dword ptr [ebp + edx*4]
lea edx, [ebp + edx*4]
or ecx, esi
mov dword ptr [edx], ecx
mov cx, word ptr [eax - 2]
mov word ptr [ebx - 6], cx
mov dx, word ptr [eax]
mov word ptr [ebx - 4], dx
mov cx, word ptr [eax + 2]
mov word ptr [ebx - 2], cx
mov ecx, 0FFFFh
mov word ptr [eax + 2], cx
mov word ptr [eax], cx
mov word ptr [eax - 2], cx
mov ecx, dword ptr [esp + 014h]
inc ecx
mov dword ptr [esp + 014h], ecx
loc_75d914:
mov ecx, dword ptr [esp + 018h]
add eax, 6
dec ecx
mov dword ptr [esp + 018h], ecx
jne near ptr loc_75d805
mov edx, dword ptr [esp + 010h]
mov eax, dword ptr [esp + 014h]
cmp eax, edx
jb near ptr loc_75d7df
mov eax, dword ptr [esp + 02Ch]
loc_75d93a:
push eax
mov eax, dword ptr ds:[_RwEngineInstance]
call dword ptr [eax + 0138h]
mov edi, dword ptr [esp + 038h]
add esp, 4
loc_75d94d:
mov ecx, dword ptr ds:[_RwEngineInstance]
push ebp
call dword ptr [ecx + 0138h]
add esp, 4
loc_75d95d:
mov eax, edi
pop edi
pop esi
pop ebp
pop ebx
add esp, 020h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
