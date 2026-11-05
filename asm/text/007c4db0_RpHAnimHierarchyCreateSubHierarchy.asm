.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RtAnimInterpolatorCreateSubInterpolator:near
extern _RwEngineInstance:byte
extern unk_c9b8cc:byte
public _RpHAnimHierarchyCreateSubHierarchy
public loc_7c4de5
public loc_7c4ded
public loc_7c4df3
public loc_7c4dfb
public loc_7c4e49
public loc_7c4e5c
public loc_7c4e69
public loc_7c4e76
public loc_7c4e78
public loc_7c4e87
public loc_7c4e8a
.text segment byte public use32 'CODE'
_RpHAnimHierarchyCreateSubHierarchy:
sub esp, 084h
push ebx
push ebp
mov ebp, dword ptr [esp + 090h]
push esi
push edi
mov edi, dword ptr [esp + 09Ch]
mov eax, dword ptr [ebp + 010h]
mov ecx, edi
shl ecx, 4
add eax, ecx
mov dword ptr [esp + 010h], ecx
mov ebx, 1
test byte ptr [eax + 8], bl
jne short loc_7c4dfb
mov edx, ebx
add eax, 018h
loc_7c4de5:
mov ecx, dword ptr [eax]
test cl, 2
je short loc_7c4ded
inc edx
loc_7c4ded:
test cl, 1
je short loc_7c4df3
dec edx
loc_7c4df3:
inc ebx
add eax, 010h
test edx, edx
jne short loc_7c4de5
loc_7c4dfb:
mov eax, dword ptr ds:[unk_c9b8cc]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 03011Eh
push eax
call dword ptr [ecx + 0144h]
mov edx, dword ptr [esp + 0A8h]
mov esi, eax
mov eax, dword ptr [esp + 0ACh]
or edx, 1
mov dword ptr [esi], edx
mov dword ptr [esi + 4], ebx
mov ecx, dword ptr [ebp + 020h]
push eax
push ebx
push edi
push ecx
call near ptr _RtAnimInterpolatorCreateSubInterpolator
add esp, 018h
mov dword ptr [esi + 020h], eax
test edi, edi
jne short loc_7c4e49
mov dword ptr [esi + 01Ch], 0FFFFFFFFh
jmp short loc_7c4e8a
loc_7c4e49:
or ecx, 0FFFFFFFFh
xor ebx, ebx
test edi, edi
lea eax, [esp + 014h]
jle short loc_7c4e87
mov ebp, dword ptr [ebp + 010h]
add ebp, 8
loc_7c4e5c:
mov edx, dword ptr [ebp]
test dl, 2
je short loc_7c4e69
mov dword ptr [eax], ecx
add eax, 4
loc_7c4e69:
test dl, 1
je short loc_7c4e76
mov ecx, dword ptr [eax - 4]
sub eax, 4
jmp short loc_7c4e78
loc_7c4e76:
mov ecx, ebx
loc_7c4e78:
inc ebx
add ebp, 010h
cmp ebx, edi
jl short loc_7c4e5c
mov ebp, dword ptr [esp + 098h]
loc_7c4e87:
mov dword ptr [esi + 01Ch], ecx
loc_7c4e8a:
mov edx, dword ptr [ebp + 010h]
mov eax, dword ptr [esp + 010h]
shl edi, 6
mov ecx, dword ptr [eax + edx*1 + 0Ch]
mov dword ptr [esi + 014h], ecx
mov edx, dword ptr [ebp + 8]
add edi, edx
mov dword ptr [esi + 0Ch], 0
mov dword ptr [esi + 8], edi
mov edx, dword ptr [ebp + 010h]
add edx, eax
mov dword ptr [esi + 018h], ebp
mov dword ptr [esi + 010h], edx
mov eax, esi
pop edi
pop esi
pop ebp
pop ebx
add esp, 084h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
