.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern __rpBuildMeshAddTriangle:near
extern __rpBuildMeshCreate:near
extern __rpBuildMeshDestroy:near
extern __rpMaterialListGetMaterial:near
extern __rpMeshOptimise:near
public _Z16RpGeometryUnlockP10RpGeometry
public loc_74c8a3
public loc_74c8d2
public loc_74c8eb
public loc_74c90a
public loc_74c910
public loc_74c919
public loc_74c932
public loc_74c951
public loc_74c961
public loc_74c97b
public loc_74c97f
public loc_74c9a3
public loc_74c9e5
public loc_74ca1d
public loc_74ca27
public loc_74ca28
public loc_74ca38
public loc_74ca41
public loc_74ca4a
.text segment byte public use32 'CODE'
_Z16RpGeometryUnlockP10RpGeometry:
sub esp, 024h
push ebx
mov ebx, dword ptr [esp + 02Ch]
push ebp
push edi
mov eax, dword ptr [ebx + 054h]
xor edi, edi
cmp eax, edi
mov dword ptr [esp + 0Ch], edi
mov dword ptr [esp + 010h], edi
mov dword ptr [esp + 014h], edi
jne near ptr loc_74ca38
mov eax, dword ptr [ebx + 010h]
push eax
call near ptr __rpBuildMeshCreate
mov ebp, eax
add esp, 4
cmp ebp, edi
mov dword ptr [esp + 028h], ebp
je near ptr loc_74ca4a
mov eax, dword ptr [ebx + 024h]
cmp eax, edi
jle near ptr loc_74ca1d
mov ecx, dword ptr ds:[_RwEngineInstance]
push esi
lea esi, [eax*4]
push 010006h
push esi
call dword ptr [ecx + 0134h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 010503h
push esi
mov dword ptr [esp + 030h], eax
call dword ptr [edx + 0134h]
mov dword ptr [esp + 034h], eax
mov eax, dword ptr ds:[_RwEngineInstance]
push 010503h
push esi
call dword ptr [eax + 0134h]
mov dword ptr [esp + 040h], eax
mov eax, dword ptr [ebx + 010h]
add esp, 018h
cmp eax, edi
mov dword ptr [esp + 01Ch], edi
jle near ptr loc_74c9e5
loc_74c8a3:
mov ecx, dword ptr [ebx + 02Ch]
mov edx, dword ptr [esp + 01Ch]
xor eax, eax
xor ebp, ebp
mov ax, word ptr [ecx + edx*8 + 6]
lea esi, [ecx + edx*8]
push eax
lea eax, [ebx + 020h]
push eax
call near ptr __rpMaterialListGetMaterial
mov ecx, dword ptr [eax]
xor edi, edi
add esp, 8
cmp word ptr [esp + 010h], di
mov dword ptr [esp + 030h], eax
jbe short loc_74c8eb
loc_74c8d2:
mov eax, dword ptr [esp + 020h]
mov edx, edi
and edx, 0FFFFh
cmp dword ptr [eax + edx*4], ecx
je short loc_74c8eb
inc edi
cmp di, word ptr [esp + 010h]
jb short loc_74c8d2
loc_74c8eb:
cmp di, word ptr [esp + 010h]
jne short loc_74c90a
mov eax, dword ptr [esp + 020h]
mov edx, edi
and edx, 0FFFFh
mov dword ptr [eax + edx*4], ecx
mov eax, dword ptr [esp + 010h]
inc eax
mov dword ptr [esp + 010h], eax
loc_74c90a:
test ecx, ecx
je short loc_74c910
mov ebp, dword ptr [ecx]
loc_74c910:
xor edx, edx
cmp word ptr [esp + 014h], dx
jbe short loc_74c932
loc_74c919:
mov eax, dword ptr [esp + 024h]
mov ecx, edx
and ecx, 0FFFFh
cmp dword ptr [eax + ecx*4], ebp
je short loc_74c932
inc edx
cmp dx, word ptr [esp + 014h]
jb short loc_74c919
loc_74c932:
cmp dx, word ptr [esp + 014h]
jne short loc_74c951
mov eax, dword ptr [esp + 024h]
mov ecx, edx
and ecx, 0FFFFh
mov dword ptr [eax + ecx*4], ebp
mov eax, dword ptr [esp + 014h]
inc eax
mov dword ptr [esp + 014h], eax
loc_74c951:
mov ecx, dword ptr [esp + 030h]
mov eax, dword ptr [ecx + 8]
xor ecx, ecx
cmp word ptr [esp + 018h], cx
jbe short loc_74c97f
loc_74c961:
mov ebp, dword ptr [esp + 028h]
mov ebx, ecx
and ebx, 0FFFFh
cmp dword ptr [ebp + ebx*4], eax
je short loc_74c97b
inc ecx
cmp cx, word ptr [esp + 018h]
jb short loc_74c961
loc_74c97b:
mov ebx, dword ptr [esp + 038h]
loc_74c97f:
cmp cx, word ptr [esp + 018h]
jne short loc_74c9a3
mov ebp, dword ptr [esp + 028h]
mov ebx, ecx
and ebx, 0FFFFh
mov dword ptr [ebp + ebx*4], eax
mov eax, dword ptr [esp + 018h]
mov ebx, dword ptr [esp + 038h]
inc eax
mov dword ptr [esp + 018h], eax
loc_74c9a3:
push ecx
mov ebp, dword ptr [esp + 030h]
push edx
mov dx, word ptr [esi + 6]
push edi
xor eax, eax
mov ax, word ptr [esi + 4]
push edx
xor ecx, ecx
xor edx, edx
mov cx, word ptr [esi + 2]
mov dx, word ptr [esi]
push eax
mov eax, dword ptr [esp + 044h]
push ecx
push edx
push eax
push ebp
call near ptr __rpBuildMeshAddTriangle
mov eax, dword ptr [esp + 040h]
mov ecx, dword ptr [ebx + 010h]
add esp, 024h
inc eax
cmp eax, ecx
mov dword ptr [esp + 01Ch], eax
jl near ptr loc_74c8a3
loc_74c9e5:
mov ecx, dword ptr [esp + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push ecx
call dword ptr [edx + 0138h]
mov eax, dword ptr [esp + 028h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push eax
call dword ptr [ecx + 0138h]
mov edx, dword ptr [esp + 030h]
mov eax, dword ptr ds:[_RwEngineInstance]
push edx
call dword ptr [eax + 0138h]
add esp, 0Ch
xor edi, edi
pop esi
loc_74ca1d:
test byte ptr [ebx + 8], 1
je short loc_74ca27
push 1
jmp short loc_74ca28
loc_74ca27:
push edi
loc_74ca28:
push ebp
call near ptr __rpMeshOptimise
add esp, 8
cmp eax, edi
je short loc_74ca41
mov dword ptr [ebx + 054h], eax
loc_74ca38:
pop edi
mov eax, ebx
pop ebp
pop ebx
add esp, 024h
ret
loc_74ca41:
push ebp
call near ptr __rpBuildMeshDestroy
add esp, 4
loc_74ca4a:
pop edi
pop ebp
xor eax, eax
pop ebx
add esp, 024h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
