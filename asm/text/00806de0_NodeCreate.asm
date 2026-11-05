.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z10RwErrorSetP7RwError:near
extern _Z8_rwerroriz:near
extern unk_c9bc60:byte
public __NodeCreate
public loc_806e27
public loc_806e53
public loc_806e91
public loc_806eb6
public loc_806ec7
public loc_806f0c
.text segment byte public use32 'CODE'
__NodeCreate:
mov eax, dword ptr [esp + 0Ch]
sub esp, 8
mov ecx, 0Ah
push ebx
mov ebx, dword ptr [eax + 02Ch]
push ebp
push esi
mov esi, dword ptr [esp + 01Ch]
push edi
xor eax, eax
mov edi, esi
rep stosd
xor edi, edi
cmp ebx, 020h
mov ebp, 1
jbe short loc_806e27
push 029h
mov dword ptr [esp + 014h], ebp
call near ptr _Z8_rwerroriz
lea ecx, [esp + 014h]
mov dword ptr [esp + 018h], eax
push ecx
call near ptr _Z10RwErrorSetP7RwError
add esp, 8
xor ebp, ebp
loc_806e27:
mov edx, dword ptr [esp + 024h]
cmp dword ptr [edx + 020h], 020h
jbe short loc_806e53
push 028h
mov dword ptr [esp + 014h], 1
call near ptr _Z8_rwerroriz
mov dword ptr [esp + 018h], eax
lea eax, [esp + 014h]
push eax
call near ptr _Z10RwErrorSetP7RwError
add esp, 8
xor ebp, ebp
loc_806e53:
mov ecx, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr ds:[unk_c9bc60]
mov eax, dword ptr [edx + ecx*1 + 038h]
cmp ebx, eax
jb short loc_806e91
push 02Ah
mov dword ptr [esp + 014h], 1
call near ptr _Z8_rwerroriz
mov dword ptr [esp + 018h], eax
lea eax, [esp + 014h]
push eax
call near ptr _Z10RwErrorSetP7RwError
add esp, 8
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
loc_806e91:
cmp ebp, edi
je short loc_806f0c
mov ecx, dword ptr [esp + 01Ch]
lea eax, [eax + eax*4]
mov edx, dword ptr [ecx + 4]
shl edx, 7
lea eax, [edx + eax*8]
mov edx, dword ptr [ecx + 8]
add eax, edx
xor edx, edx
cmp ebx, edi
mov dword ptr [esi + 8], eax
mov dword ptr [esi + 4], ebx
jbe short loc_806ec7
loc_806eb6:
mov dword ptr [eax], 0FFFFFFFFh
mov ebx, dword ptr [esi + 4]
add eax, 4
inc edx
cmp edx, ebx
jb short loc_806eb6
loc_806ec7:
mov edx, dword ptr ds:[_RwEngineInstance]
mov eax, dword ptr ds:[unk_c9bc60]
mov eax, dword ptr [eax + edx*1 + 038h]
lea edx, [eax*8]
sub edx, eax
mov eax, dword ptr [ecx + 4]
lea eax, [eax + edx*2]
lea edx, [eax + eax*2]
mov eax, dword ptr [ecx + 8]
lea eax, [eax + edx*4]
mov edx, dword ptr [esp + 024h]
mov dword ptr [eax], edi
mov dword ptr [eax + 4], edi
mov dword ptr [eax + 8], edi
mov dword ptr [esi + 01Ch], eax
mov dword ptr [esi + 020h], edi
mov dword ptr [esi + 024h], edi
mov dword ptr [esi], edx
mov eax, dword ptr [ecx + 4]
inc eax
mov dword ptr [ecx + 4], eax
loc_806f0c:
pop edi
mov eax, ebp
pop esi
pop ebp
pop ebx
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
