.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z17RpHAnimIDGetIndexP16RpHAnimHierarchyi:near
extern _Z29GetAnimHierarchyFromSkinClumpP7RpClump:near
extern _Z30RpHAnimHierarchyGetMatrixArrayP16RpHAnimHierarchy:near
extern _Znaj:near
extern dummy_616BD0:near
extern dummy_617460:near
extern g_boneNodeMan:byte
extern sub_617050:near
extern sub_6177b0:near
extern unk_8d26d2:byte
public sub_617ca0
public loc_617d00
public loc_617d57
public loc_617d72
public loc_617d84
public loc_617d90
public loc_617dc0
public loc_617dd4
public loc_617de6
public loc_617dee
.text segment byte public use32 'CODE'
sub_617ca0:
sub esp, 080h
push ebx
push ebp
push esi
mov esi, ecx
mov eax, dword ptr [esi + 8]
mov dword ptr [esi + 0Ch], 0
mov eax, dword ptr [eax + 018h]
push edi
push eax
call near ptr _Z29GetAnimHierarchyFromSkinClumpP7RpClump
mov ecx, dword ptr [esp + 0A8h]
mov edi, dword ptr [esp + 098h]
mov ebp, eax
push ecx
push ebp
call near ptr _Z17RpHAnimIDGetIndexP16RpHAnimHierarchyi
push ebp
mov ebx, eax
call near ptr _Z30RpHAnimHierarchyGetMatrixArrayP16RpHAnimHierarchy
shl ebx, 6
add eax, ebx
mov dword ptr [esi + 014h], eax
mov eax, dword ptr [esp + 0B4h]
mov ecx, edi
add esp, 010h
cmp ecx, eax
mov word ptr [esi + 02Ch], ax
je short loc_617d57
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_617d00:
mov ecx, offset g_boneNodeMan
call near ptr dummy_617460
push edi
push ebp
mov ebx, eax
call near ptr _Z17RpHAnimIDGetIndexP16RpHAnimHierarchyi
lea edx, [eax + eax*2]
mov eax, dword ptr [esp + 0B0h]
mov ecx, dword ptr [eax + edx*8 + 010h]
add esp, 8
push ecx
push edi
mov ecx, ebx
call near ptr sub_6177b0
mov eax, dword ptr [esi + 0Ch]
mov dword ptr [esp + eax*4 + 010h], ebx
inc eax
push edi
mov dword ptr [esi + 0Ch], eax
call near ptr sub_617050
lea edx, [eax + eax*4]
movsx edi, word ptr [edx*8 + unk_8d26d2]
mov eax, dword ptr [esp + 0A8h]
add esp, 4
cmp edi, eax
jne short loc_617d00
loc_617d57:
mov eax, dword ptr [esi + 0Ch]
shl eax, 2
push eax
call near ptr _Znaj
mov ecx, dword ptr [esi + 0Ch]
mov dword ptr [esi + 010h], eax
add esp, 4
xor eax, eax
test ecx, ecx
jle short loc_617d84
loc_617d72:
mov ecx, dword ptr [esi + 010h]
mov edx, dword ptr [esp + eax*4 + 010h]
mov dword ptr [ecx + eax*4], edx
mov ecx, dword ptr [esi + 0Ch]
inc eax
cmp eax, ecx
jl short loc_617d72
loc_617d84:
mov eax, dword ptr [esi + 0Ch]
xor ebx, ebx
test eax, eax
jle short loc_617dee
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_617d90:
mov eax, dword ptr [esi + 010h]
mov ecx, dword ptr [eax + ebx*4]
mov edx, dword ptr [ecx + 8]
push edx
call near ptr sub_617050
lea eax, [eax + eax*4]
movsx edi, word ptr [eax*8 + unk_8d26d2]
add esp, 4
cmp edi, -1
jle short loc_617de6
mov ecx, dword ptr [esi + 0Ch]
xor eax, eax
test ecx, ecx
jle short loc_617de6
mov edx, dword ptr [esi + 010h]
mov ecx, edx
loc_617dc0:
mov ebp, dword ptr [ecx]
cmp dword ptr [ebp + 8], edi
je short loc_617dd4
mov ebp, dword ptr [esi + 0Ch]
inc eax
add ecx, 4
cmp eax, ebp
jl short loc_617dc0
jmp short loc_617de6
loc_617dd4:
mov eax, dword ptr [edx + eax*4]
test eax, eax
je short loc_617de6
mov ecx, dword ptr [edx + ebx*4]
push ecx
mov ecx, eax
call near ptr dummy_616BD0
loc_617de6:
mov eax, dword ptr [esi + 0Ch]
inc ebx
cmp ebx, eax
jl short loc_617d90
loc_617dee:
pop edi
pop esi
pop ebp
pop ebx
add esp, 080h
ret 018h
db 090h,090h,090h,090h,090h
.text ends
end
