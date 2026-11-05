.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _PipelineNodeDestroy:near
extern _RwEngineInstance:byte
extern _Z10RwErrorSetP7RwError:near
extern _Z8_rwerroriz:near
extern __NodeCreate:near
extern unk_c9bc60:byte
public _Z23RxLockedPipeAddFragmentP10RxPipelinePjP16RxNodeDefinitionz
public loc_806c0f
public loc_806c4b
public loc_806c65
public loc_806c8e
public loc_806c90
public loc_806ca5
public loc_806cb1
public loc_806cff
public loc_806d28
public loc_806d32
public loc_806d4c
public loc_806d56
public loc_806d66
public loc_806d85
public loc_806db2
public loc_806db4
public loc_806dd2
.text segment byte public use32 'CODE'
_Z23RxLockedPipeAddFragmentP10RxPipelinePjP16RxNodeDefinitionz:
sub esp, 018h
push ebx
push ebp
mov ebp, dword ptr [esp + 024h]
push esi
test ebp, ebp
push edi
je near ptr loc_806d85
cmp dword ptr [ebp], 0
je near ptr loc_806db2
mov eax, dword ptr [esp + 034h]
xor edx, edx
test eax, eax
je near ptr loc_806dd2
lea ecx, [esp + 034h]
loc_806c0f:
mov esi, dword ptr [ecx + 4]
add ecx, 4
inc edx
test esi, esi
jne short loc_806c0f
test edx, edx
mov dword ptr [esp + 020h], edx
je near ptr loc_806dd2
mov edi, dword ptr [ebp + 4]
mov ebx, dword ptr ds:[unk_c9bc60]
xor esi, esi
mov dword ptr [esp + 01Ch], edi
lea ecx, [edi + edx*1]
mov edx, dword ptr ds:[_RwEngineInstance]
cmp ecx, dword ptr [ebx + edx*1 + 038h]
jbe short loc_806c4b
push 02Ah
jmp near ptr loc_806db4
loc_806c4b:
lea edi, [edi + edi*4]
lea ecx, [esp + 034h]
shl edi, 3
mov dword ptr [esp + 010h], 0
mov dword ptr [esp + 018h], ecx
mov dword ptr [esp + 014h], edi
loc_806c65:
mov ebx, dword ptr [ebp + 8]
push eax
add ebx, edi
push ebx
push ebp
call near ptr __NodeCreate
add esp, 0Ch
test eax, eax
je near ptr loc_806d32
test esi, esi
je short loc_806cff
test ebx, ebx
je short loc_806c8e
cmp dword ptr [ebx], 0
je short loc_806c8e
mov edi, ebx
jmp short loc_806c90
loc_806c8e:
xor edi, edi
loc_806c90:
cmp dword ptr [esi], 0
je short loc_806ca5
mov eax, dword ptr [esi + 4]
test eax, eax
jbe short loc_806ca5
mov esi, dword ptr [esi + 8]
mov dword ptr [esp + 02Ch], esi
jmp short loc_806cb1
loc_806ca5:
mov dword ptr [esp + 02Ch], 0
mov esi, dword ptr [esp + 02Ch]
loc_806cb1:
cmp dword ptr [ebp], 0
je short loc_806d28
test esi, esi
je short loc_806d28
cmp dword ptr [esi], -1
jne short loc_806d28
test edi, edi
je short loc_806d28
cmp dword ptr [edi], 0
je short loc_806d28
mov esi, dword ptr [ebp + 8]
mov ecx, edi
sub ecx, esi
mov eax, 066666667h
imul ecx
sar edx, 4
mov eax, edx
shr eax, 01Fh
add edx, eax
lea ecx, [edx + edx*4]
lea eax, [esi + ecx*8]
cmp eax, edi
jne short loc_806d28
cmp edx, dword ptr [ebp + 4]
jae short loc_806d28
cmp edx, -1
je short loc_806d28
mov ecx, dword ptr [esp + 02Ch]
mov edi, dword ptr [esp + 014h]
mov dword ptr [ecx], edx
loc_806cff:
mov eax, dword ptr [esp + 010h]
add edi, 028h
inc eax
mov esi, ebx
mov dword ptr [esp + 010h], eax
mov eax, dword ptr [esp + 018h]
add eax, 4
mov dword ptr [esp + 014h], edi
mov dword ptr [esp + 018h], eax
mov eax, dword ptr [eax]
test eax, eax
jne near ptr loc_806c65
jmp short loc_806d32
loc_806d28:
push ebp
push ebx
call near ptr _PipelineNodeDestroy
add esp, 8
loc_806d32:
mov edi, dword ptr [esp + 010h]
mov eax, dword ptr [esp + 020h]
cmp edi, eax
jne short loc_806d56
mov eax, dword ptr [esp + 030h]
test eax, eax
je short loc_806d4c
mov edx, dword ptr [esp + 01Ch]
mov dword ptr [eax], edx
loc_806d4c:
pop edi
mov eax, ebp
pop esi
pop ebp
pop ebx
add esp, 018h
ret
loc_806d56:
test edi, edi
je short loc_806dd2
mov eax, dword ptr [esp + 01Ch]
add eax, edi
lea esi, [eax + eax*4]
shl esi, 3
loc_806d66:
mov ecx, dword ptr [ebp + 8]
sub esi, 028h
add ecx, esi
push ebp
push ecx
call near ptr _PipelineNodeDestroy
add esp, 8
dec edi
jne short loc_806d66
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
add esp, 018h
ret
loc_806d85:
push 080000016h
mov dword ptr [esp + 024h], 1
call near ptr _Z8_rwerroriz
lea edx, [esp + 024h]
mov dword ptr [esp + 028h], eax
push edx
call near ptr _Z10RwErrorSetP7RwError
add esp, 8
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 018h
ret
loc_806db2:
push 034h
loc_806db4:
mov dword ptr [esp + 024h], 1
call near ptr _Z8_rwerroriz
mov dword ptr [esp + 028h], eax
lea eax, [esp + 024h]
push eax
call near ptr _Z10RwErrorSetP7RwError
add esp, 8
loc_806dd2:
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
add esp, 018h
ret
db 090h,090h,090h,090h
.text ends
end
