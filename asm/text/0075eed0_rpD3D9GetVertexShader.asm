.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwD3D9DeleteVertexShader:near
extern _RwEngineInstance:byte
extern __rpD3D9GenerateVertexShader:near
extern _memmove:near
extern unk_c926f8:byte
extern unk_c9270c:byte
extern unk_c94bf8:byte
extern unk_c94bfc:byte
public __rpD3D9GetVertexShader
public loc_75eef5
public loc_75ef25
public loc_75ef28
public loc_75ef31
public loc_75ef34
public loc_75ef36
public loc_75ef49
public loc_75ef7b
public loc_75ef7f
public loc_75ef91
public loc_75ef9a
public loc_75efc6
public loc_75efd2
public loc_75efd8
public loc_75effe
public loc_75f019
public loc_75f047
.text segment byte public use32 'CODE'
__rpD3D9GetVertexShader:
mov eax, dword ptr ds:[unk_c94bfc]
push ebx
push ebp
mov ebp, dword ptr [esp + 0Ch]
mov ecx, dword ptr [eax]
push esi
mov esi, dword ptr [ebp]
push edi
cmp ecx, esi
je short loc_75ef49
mov ecx, dword ptr ds:[unk_c94bf8]
xor edi, edi
test ecx, ecx
jle short loc_75ef31
lea ebx, [ecx - 1]
loc_75eef5:
cmp ecx, 1
jle near ptr loc_75ef7f
mov eax, ecx
and ecx, 1
cdq
sub eax, edx
mov edx, edi
sar eax, 1
add edx, eax
lea eax, [ecx + edx*1 - 1]
lea ecx, [eax + eax*4]
mov ecx, dword ptr [ecx*4 + unk_c926f8]
cmp esi, ecx
je short loc_75ef7b
jae short loc_75ef25
lea ebx, [eax - 1]
jmp short loc_75ef28
loc_75ef25:
lea edi, [eax + 1]
loc_75ef28:
mov ecx, ebx
sub ecx, edi
inc ecx
test ecx, ecx
jg short loc_75eef5
loc_75ef31:
or esi, 0FFFFFFFFh
loc_75ef34:
sub esi, edi
loc_75ef36:
test esi, esi
jl short loc_75ef9a
lea eax, [esi + esi*4]
lea eax, [eax*4 + unk_c926f8]
mov dword ptr ds:[unk_c94bfc], eax
loc_75ef49:
mov edx, dword ptr ds:[_RwEngineInstance]
xor ecx, ecx
pop edi
pop esi
mov cx, word ptr [edx + 8]
pop ebp
mov dword ptr [eax + 4], ecx
mov ecx, dword ptr ds:[unk_c94bfc]
mov eax, dword ptr [esp + 0Ch]
pop ebx
mov edx, dword ptr [ecx + 0Ch]
mov dword ptr [eax], edx
mov ecx, dword ptr [ecx + 010h]
mov dword ptr [eax + 4], ecx
mov edx, dword ptr ds:[unk_c94bfc]
mov eax, dword ptr [edx + 8]
ret
loc_75ef7b:
mov esi, eax
jmp short loc_75ef36
loc_75ef7f:
lea edx, [edi + edi*4]
mov eax, dword ptr [edx*4 + unk_c926f8]
cmp esi, eax
jne short loc_75ef91
mov esi, edi
jmp short loc_75ef36
loc_75ef91:
jb short loc_75ef31
mov esi, 0FFFFFFFEh
jmp short loc_75ef34
loc_75ef9a:
mov ebx, dword ptr [esp + 018h]
push ebx
push ebp
call near ptr __rpD3D9GenerateVertexShader
mov ebp, eax
mov eax, dword ptr ds:[unk_c94bf8]
add esp, 8
cmp eax, 0100h
jl short loc_75f019
cmp eax, 1
mov esi, offset unk_c926f8
jle short loc_75efd8
mov ecx, offset unk_c9270c
dec eax
loc_75efc6:
mov edx, dword ptr [ecx + 4]
mov edi, dword ptr [esi + 4]
cmp edx, edi
jae short loc_75efd2
mov esi, ecx
loc_75efd2:
add ecx, 014h
dec eax
jne short loc_75efc6
loc_75efd8:
mov eax, dword ptr [esp + 014h]
xor edx, edx
mov ecx, dword ptr [eax]
mov eax, dword ptr ds:[_RwEngineInstance]
mov dword ptr [esi], ecx
mov dx, word ptr [eax + 8]
mov eax, dword ptr [esi + 8]
test eax, eax
mov dword ptr [esi + 4], edx
je short loc_75effe
push eax
call near ptr _RwD3D9DeleteVertexShader
add esp, 4
loc_75effe:
mov dword ptr [esi + 8], ebp
mov ecx, dword ptr [ebx]
mov dword ptr [esi + 0Ch], ecx
mov edx, dword ptr [ebx + 4]
mov dword ptr [esi + 010h], edx
mov dword ptr ds:[unk_c94bfc], esi
pop edi
mov eax, ebp
pop esi
pop ebp
pop ebx
ret
loc_75f019:
or edi, 0FFFFFFFFh
sub edi, esi
cmp edi, eax
jge short loc_75f047
lea ecx, [edi + edi*4]
lea eax, [eax + eax*4]
shl ecx, 2
shl eax, 2
sub eax, ecx
lea edx, [ecx + unk_c926f8]
push eax
lea eax, [ecx + unk_c9270c]
push edx
push eax
call near ptr _memmove
add esp, 0Ch
loc_75f047:
mov edx, dword ptr [esp + 014h]
lea ecx, [edi + edi*4]
pop edi
pop esi
lea eax, [ecx*4 + unk_c926f8]
mov dword ptr ds:[unk_c94bfc], eax
mov ecx, dword ptr [edx]
mov dword ptr [eax], ecx
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c94bfc]
xor edx, edx
mov dx, word ptr [eax + 8]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr ds:[unk_c94bfc]
mov dword ptr [edx + 8], ebp
mov ecx, dword ptr ds:[unk_c94bfc]
mov eax, dword ptr [ebx]
mov dword ptr [ecx + 0Ch], eax
mov eax, dword ptr ds:[unk_c94bfc]
mov edx, dword ptr [ebx + 4]
mov dword ptr [eax + 010h], edx
mov eax, dword ptr ds:[unk_c94bf8]
inc eax
mov dword ptr ds:[unk_c94bf8], eax
mov eax, ebp
pop ebp
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
