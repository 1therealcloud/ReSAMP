.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern RpSkinGeometryGetSkin:near
extern RpSkinGetVertexBoneWeights:near
extern _RpGeometryCreate:near
extern _RpGeometryTriangleSetMaterial:near
extern _RpGeometryTriangleSetVertexIndices:near
extern _RpMorphTargetCalcBoundingSphere:near
extern _RpSkinGetVertexBoneIndices:near
extern _Z16RpGeometryUnlockP10RpGeometry:near
extern _Znwj:near
extern sub_5a56e0:near
public sub_5a6530
public loc_5a6560
public loc_5a6574
public loc_5a657d
public loc_5a65e6
public loc_5a6611
public loc_5a668d
public loc_5a66a0
public loc_5a66ef
public loc_5a66fd
public loc_5a6717
public loc_5a6794
public loc_5a67d7
public loc_5a684c
public loc_5a6860
.text segment byte public use32 'CODE'
sub_5a6530:
sub esp, 084h
push ebx
push ebp
push esi
push edi
mov edi, dword ptr [esp + 0A8h]
xor ebp, ebp
xor esi, esi
xor ecx, ecx
xor edx, edx
test edi, edi
mov dword ptr [esp + 02Ch], ebp
mov dword ptr [esp + 018h], esi
jbe short loc_5a657d
jmp short loc_5a6560
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
mov edi, edi
loc_5a6560:
mov eax, dword ptr [esp + 0ACh]
mov eax, dword ptr [eax + edx*4]
test eax, eax
je short loc_5a6574
add esi, dword ptr [eax + 014h]
add ecx, dword ptr [eax + 010h]
loc_5a6574:
inc edx
cmp edx, edi
jb short loc_5a6560
mov dword ptr [esp + 018h], esi
loc_5a657d:
push 035h
push ecx
push esi
call near ptr _RpGeometryCreate
mov ecx, dword ptr [esp + 0A8h]
mov edi, eax
mov dword ptr [ecx], edi
mov esi, dword ptr [edi + 05Ch]
mov eax, dword ptr [esi + 018h]
mov edx, dword ptr [esi + 014h]
mov ecx, dword ptr [edi + 034h]
mov ebx, dword ptr [edi + 02Ch]
mov dword ptr [esp + 01Ch], eax
mov eax, dword ptr [esp + 0B4h]
add esp, 0Ch
test eax, eax
mov dword ptr [esp + 03Ch], edi
mov dword ptr [esp + 038h], esi
mov dword ptr [esp + 024h], edx
mov dword ptr [esp + 030h], ecx
mov dword ptr [esp + 01Ch], ebx
jbe near ptr loc_5a6717
mov edx, dword ptr [esp + 0ACh]
mov ecx, dword ptr [esp + 0B0h]
sub ecx, edx
mov dword ptr [esp + 020h], edx
mov dword ptr [esp + 040h], ecx
mov dword ptr [esp + 014h], eax
loc_5a65e6:
mov edx, dword ptr [esp + 020h]
mov edx, dword ptr [edx]
test edx, edx
je near ptr loc_5a66fd
mov eax, dword ptr [edx + 010h]
mov ecx, dword ptr [edx + 014h]
mov esi, dword ptr [edx + 05Ch]
mov dword ptr [esp + 034h], eax
xor eax, eax
test ecx, ecx
mov dword ptr [esp + 028h], ecx
jle near ptr loc_5a668d
xor ecx, ecx
loc_5a6611:
mov edi, dword ptr [esi + 014h]
mov ebx, dword ptr [esp + 024h]
add edi, ecx
mov ebp, dword ptr [edi]
mov dword ptr [ebx], ebp
mov ebp, dword ptr [edi + 4]
mov dword ptr [ebx + 4], ebp
mov edi, dword ptr [edi + 8]
mov dword ptr [ebx + 8], edi
mov edi, dword ptr [esi + 018h]
mov ebx, dword ptr [esp + 010h]
add edi, ecx
mov ebp, dword ptr [edi]
mov dword ptr [ebx], ebp
mov ebp, dword ptr [edi + 4]
mov dword ptr [ebx + 4], ebp
mov edi, dword ptr [edi + 8]
mov dword ptr [ebx + 8], edi
mov ebx, dword ptr [edx + 034h]
mov ebp, dword ptr [ebx + eax*8]
mov edi, dword ptr [esp + 030h]
mov dword ptr [edi], ebp
mov ebx, dword ptr [ebx + eax*8 + 4]
mov ebp, dword ptr [esp + 024h]
mov dword ptr [edi + 4], ebx
mov ebx, 0Ch
add ebp, ebx
add edi, 8
mov dword ptr [esp + 024h], ebp
mov ebp, dword ptr [esp + 010h]
add ebp, ebx
mov dword ptr [esp + 030h], edi
mov edi, dword ptr [esp + 028h]
inc eax
add ecx, ebx
cmp eax, edi
mov dword ptr [esp + 010h], ebp
jl short loc_5a6611
mov ebp, dword ptr [esp + 02Ch]
mov ebx, dword ptr [esp + 01Ch]
mov edi, dword ptr [esp + 03Ch]
loc_5a668d:
mov eax, dword ptr [esp + 034h]
test eax, eax
mov esi, dword ptr [edx + 02Ch]
jle short loc_5a66ef
mov dword ptr [esp + 01Ch], eax
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_5a66a0:
xor ecx, ecx
mov cx, word ptr [esi + 4]
xor edx, edx
mov dx, word ptr [esi + 2]
xor eax, eax
mov ax, word ptr [esi]
add cx, bp
add dx, bp
add ax, bp
push ecx
push edx
push eax
push ebx
push edi
call near ptr _RpGeometryTriangleSetVertexIndices
mov ecx, dword ptr [esp + 054h]
mov edx, dword ptr [esp + 034h]
mov eax, dword ptr [ecx + edx*1]
push eax
push ebx
push edi
call near ptr _RpGeometryTriangleSetMaterial
mov eax, dword ptr [esp + 03Ch]
add esp, 020h
add ebx, 8
add esi, 8
dec eax
mov dword ptr [esp + 01Ch], eax
jne short loc_5a66a0
mov dword ptr [esp + 01Ch], ebx
loc_5a66ef:
mov eax, dword ptr [esp + 028h]
mov esi, dword ptr [esp + 038h]
add ebp, eax
mov dword ptr [esp + 02Ch], ebp
loc_5a66fd:
mov ecx, dword ptr [esp + 020h]
mov eax, dword ptr [esp + 014h]
add ecx, 4
dec eax
mov dword ptr [esp + 020h], ecx
mov dword ptr [esp + 014h], eax
jne near ptr loc_5a65e6
loc_5a6717:
lea ecx, [esp + 044h]
push ecx
push esi
call near ptr _RpMorphTargetCalcBoundingSphere
mov edx, dword ptr [esp + 04Ch]
add esi, 4
mov dword ptr [esi], edx
mov eax, dword ptr [esp + 050h]
mov dword ptr [esi + 4], eax
mov ecx, dword ptr [esp + 054h]
mov dword ptr [esi + 8], ecx
mov edx, dword ptr [esp + 058h]
push edi
mov dword ptr [esi + 0Ch], edx
call near ptr _Z16RpGeometryUnlockP10RpGeometry
mov esi, dword ptr [esp + 024h]
mov eax, esi
shl eax, 4
push eax
call near ptr _Znwj
mov edi, dword ptr [esp + 0B0h]
lea ecx, [esi*4]
push ecx
mov dword ptr [edi], eax
call near ptr _Znwj
mov edx, dword ptr [esp + 0B8h]
mov dword ptr [edx], eax
mov esi, eax
mov eax, dword ptr [edi]
mov dword ptr [esp + 024h], eax
mov eax, dword ptr [esp + 0BCh]
xor ebp, ebp
add esp, 014h
test eax, eax
mov dword ptr [esp + 014h], ebp
jbe near ptr loc_5a6860
loc_5a6794:
mov ecx, dword ptr [esp + 0ACh]
mov edi, dword ptr [ecx + ebp*4]
test edi, edi
je near ptr loc_5a684c
push edi
call near ptr RpSkinGeometryGetSkin
mov edx, dword ptr [edi + 014h]
mov ebx, eax
mov eax, dword ptr [esp + 09Ch]
push ebp
push eax
lea ecx, [esp + 060h]
push ecx
mov dword ptr [esp + 028h], edx
call near ptr sub_5a56e0
mov eax, dword ptr [esp + 028h]
add esp, 010h
xor edi, edi
test eax, eax
jle short loc_5a684c
xor ebp, ebp
loc_5a67d7:
push ebx
call near ptr _RpSkinGetVertexBoneIndices
movzx edx, byte ptr [eax + edi*4]
mov cl, byte ptr [esp + edx*1 + 058h]
lea eax, [eax + edi*4]
mov byte ptr [esi], cl
movzx edx, byte ptr [eax + 1]
mov cl, byte ptr [esp + edx*1 + 058h]
mov byte ptr [esi + 1], cl
movzx edx, byte ptr [eax + 2]
mov cl, byte ptr [esp + edx*1 + 058h]
mov byte ptr [esi + 2], cl
movzx edx, byte ptr [eax + 3]
mov al, byte ptr [esp + edx*1 + 058h]
push ebx
mov byte ptr [esi + 3], al
call near ptr RpSkinGetVertexBoneWeights
mov ecx, dword ptr [esp + 018h]
add eax, ebp
mov edx, dword ptr [eax]
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [eax + 8]
mov dword ptr [ecx + 8], edx
mov eax, dword ptr [eax + 0Ch]
mov dword ptr [ecx + 0Ch], eax
mov eax, ecx
add eax, 010h
add esp, 8
add esi, 4
mov dword ptr [esp + 010h], eax
mov eax, dword ptr [esp + 018h]
inc edi
add ebp, 010h
cmp edi, eax
jl short loc_5a67d7
mov ebp, dword ptr [esp + 014h]
loc_5a684c:
mov eax, dword ptr [esp + 0A8h]
inc ebp
cmp ebp, eax
mov dword ptr [esp + 014h], ebp
jb near ptr loc_5a6794
loc_5a6860:
pop edi
pop esi
pop ebp
pop ebx
add esp, 084h
ret
db 090h,090h,090h,090h,090h
.text ends
end
