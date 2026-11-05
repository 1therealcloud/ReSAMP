.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CMemoryMgr6MallocEj:near
public _ZN9CColModel12AllocateDataEiiiiib
public loc_40f8a4
public loc_40f8ab
public loc_40f932
public loc_40f93b
public loc_40f93e
public loc_40f951
public loc_40f954
public loc_40f96c
public loc_40f96f
public loc_40f983
public loc_40f986
.text segment byte public use32 'CODE'
_ZN9CColModel12AllocateDataEiiiiib:
push ecx
mov eax, dword ptr [esp + 8]
push ebx
mov ebx, dword ptr [esp + 014h]
push esi
mov esi, ecx
mov dl, byte ptr [esi + 029h]
mov cl, byte ptr [esp + 024h]
lea eax, [eax + eax*4]
or dl, 2
test cl, cl
lea eax, [eax*4 + 030h]
mov byte ptr [esi + 029h], dl
mov dword ptr [esp + 8], eax
je short loc_40f8a4
lea ecx, [ebx + ebx*8]
lea eax, [eax + ecx*4]
jmp short loc_40f8ab
loc_40f8a4:
mov edx, ebx
shl edx, 5
add eax, edx
loc_40f8ab:
push ebp
mov ebp, dword ptr [esp + 020h]
push edi
mov edi, dword ptr [esp + 01Ch]
imul edi, edi, 01Ch
lea ebp, [ebp + ebp*2]
shl ebp, 1
lea ecx, [ebp + edi*1]
lea edx, [eax + ecx*1 + 3]
mov eax, dword ptr [esp + 028h]
and edx, 0FFFFFFFCh
lea ecx, [edx + eax*8]
push 0
push ecx
call near ptr _ZN10CMemoryMgr6MallocEj
mov dx, word ptr [esp + 020h]
mov dword ptr [esi + 02Ch], eax
mov word ptr [eax], dx
mov eax, dword ptr [esi + 02Ch]
mov dx, word ptr [esp + 024h]
mov byte ptr [eax + 6], bl
mov ecx, dword ptr [esi + 02Ch]
mov word ptr [ecx + 2], dx
mov eax, dword ptr [esi + 02Ch]
mov cx, word ptr [esp + 030h]
mov word ptr [eax + 4], cx
mov eax, dword ptr [esi + 02Ch]
lea edx, [eax + 030h]
mov dword ptr [eax + 8], edx
mov eax, dword ptr [esp + 018h]
mov ecx, dword ptr [esi + 02Ch]
xor edx, edx
add esp, 8
cmp ebx, edx
je short loc_40f93b
lea edx, [eax + ecx*1]
mov dword ptr [ecx + 010h], edx
mov cl, byte ptr [esp + 02Ch]
test cl, cl
je short loc_40f932
lea ecx, [ebx + ebx*8]
lea eax, [eax + ecx*4]
xor edx, edx
jmp short loc_40f93e
loc_40f932:
shl ebx, 5
add eax, ebx
xor edx, edx
jmp short loc_40f93e
loc_40f93b:
mov dword ptr [ecx + 010h], edx
loc_40f93e:
cmp dword ptr [esp + 01Ch], edx
mov ecx, dword ptr [esi + 02Ch]
je short loc_40f951
lea ebx, [eax + ecx*1]
mov dword ptr [ecx + 0Ch], ebx
add eax, edi
jmp short loc_40f954
loc_40f951:
mov dword ptr [ecx + 0Ch], edx
loc_40f954:
cmp dword ptr [esp + 024h], edx
mov ecx, dword ptr [esi + 02Ch]
je short loc_40f96c
lea edi, [eax + ecx*1]
lea eax, [ebp + eax*1 + 3]
mov dword ptr [ecx + 014h], edi
and eax, 0FFFFFFFCh
jmp short loc_40f96f
loc_40f96c:
mov dword ptr [ecx + 014h], edx
loc_40f96f:
mov ecx, dword ptr [esp + 028h]
pop edi
cmp ecx, edx
mov ecx, dword ptr [esi + 02Ch]
pop ebp
je short loc_40f983
add eax, ecx
mov dword ptr [ecx + 018h], eax
jmp short loc_40f986
loc_40f983:
mov dword ptr [ecx + 018h], edx
loc_40f986:
mov eax, dword ptr [esi + 02Ch]
mov bl, byte ptr [esp + 024h]
mov dword ptr [eax + 01Ch], edx
mov esi, dword ptr [esi + 02Ch]
mov cl, byte ptr [esi + 7]
mov al, byte ptr [esi + 7]
xor cl, bl
and cl, 1
xor al, cl
mov byte ptr [esi + 7], al
pop esi
pop ebx
pop ecx
ret 018h
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
