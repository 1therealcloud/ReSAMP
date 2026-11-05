.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern __rwFreeListCreate:near
extern unk_8e26e0:byte
extern unk_c9a730:byte
public _RwPalQuantInit
public loc_80c48e
public loc_80c49d
public loc_80c4b5
public loc_80c4b7
public loc_80c4c5
public loc_80c4d2
.text segment byte public use32 'CODE'
_RwPalQuantInit:
push ecx
push ebp
push esi
push edi
mov edi, dword ptr ds:[unk_8e26e0]
mov eax, 1
mov ecx, edi
shl eax, cl
xor ebp, ebp
test eax, eax
mov dword ptr [esp + 0Ch], eax
jbe short loc_80c4d2
push ebx
loc_80c48e:
xor ebx, ebx
xor edx, edx
test edi, edi
jbe short loc_80c4c5
lea esi, [edi*4 - 4]
loc_80c49d:
mov eax, 1
mov ecx, edx
shl eax, cl
db 085h,0C5h ; test ebp, eax
je short loc_80c4b5
mov eax, 1
mov ecx, esi
shl eax, cl
jmp short loc_80c4b7
loc_80c4b5:
xor eax, eax
loc_80c4b7:
or ebx, eax
inc edx
sub esi, 4
cmp edx, edi
jb short loc_80c49d
mov eax, dword ptr [esp + 010h]
loc_80c4c5:
mov dword ptr [ebp*4 + unk_c9a730], ebx
inc ebp
cmp ebp, eax
jb short loc_80c48e
pop ebx
loc_80c4d2:
push 030411h
push 4
push 0400h
push 05Ch
call near ptr __rwFreeListCreate
mov esi, dword ptr [esp + 024h]
push 030411h
push eax
mov dword ptr [esi + 04004h], eax
mov ecx, dword ptr ds:[_RwEngineInstance]
call dword ptr [ecx + 0144h]
add esp, 018h
mov dword ptr [esi + 04000h], eax
lea edi, [eax + 01Ch]
mov ecx, 010h
xor eax, eax
rep stosd
pop edi
pop esi
mov eax, 1
pop ebp
pop ecx
ret
.text ends
end
