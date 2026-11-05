.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _PipelineTopSort
public loc_8067f7
public loc_8068d9
public loc_8068eb
public loc_806900
public loc_806908
public loc_806910
public loc_806925
public loc_806944
public loc_80697a
public loc_806982
.text segment byte public use32 'CODE'
_PipelineTopSort:
sub esp, 040h
mov eax, dword ptr [esp + 048h]
push ebx
mov ebx, dword ptr [esp + 048h]
push ebp
push esi
push edi
mov ecx, dword ptr [ebx + 4]
cmp ecx, eax
mov dword ptr [esp + 018h], ecx
je near ptr loc_806925
mov edx, dword ptr [ebx]
lea ecx, [ecx + ecx*4]
lea eax, [eax + eax*4]
mov dword ptr [esp + 054h], 020h
mov edx, dword ptr [edx + 8]
shl ecx, 3
shl eax, 3
mov edi, dword ptr [edx + ecx*1 + 8]
mov esi, dword ptr [eax + edx*1 + 8]
mov dword ptr [esp + 014h], edi
mov edx, esi
sub edi, esi
loc_8067f7:
mov ebp, dword ptr [edi + edx*1]
add edx, 4
mov dword ptr [esp + 010h], ebp
mov ebp, dword ptr [edx - 4]
mov dword ptr [edi + edx*1 - 4], ebp
mov ebp, dword ptr [esp + 010h]
mov dword ptr [edx - 4], ebp
mov ebp, dword ptr [esp + 054h]
dec ebp
mov dword ptr [esp + 054h], ebp
jne short loc_8067f7
mov edx, dword ptr [ebx]
mov edx, dword ptr [edx + 8]
mov dword ptr [edx + ecx*1 + 8], esi
mov edx, dword ptr [ebx]
mov esi, dword ptr [esp + 014h]
mov edx, dword ptr [edx + 8]
mov dword ptr [edx + eax*1 + 8], esi
mov edx, dword ptr [ebx]
mov esi, dword ptr [edx + 8]
mov edx, dword ptr [esi + ecx*1 + 01Ch]
mov esi, dword ptr [eax + esi*1 + 01Ch]
mov edi, edx
mov dword ptr [esp + 054h], esi
mov ebp, dword ptr [edi]
mov dword ptr [esp + 01Ch], ebp
mov ebp, dword ptr [edi + 4]
mov dword ptr [esp + 020h], ebp
mov ebp, dword ptr [esi]
mov edi, dword ptr [edi + 8]
mov dword ptr [esp + 024h], edi
mov edi, edx
mov dword ptr [edi], ebp
mov ebp, dword ptr [esi + 4]
mov dword ptr [edi + 4], ebp
mov esi, dword ptr [esi + 8]
mov ebp, dword ptr [esp + 01Ch]
mov dword ptr [edi + 8], esi
mov esi, dword ptr [esp + 054h]
mov edi, esi
mov dword ptr [edi], ebp
mov ebp, dword ptr [esp + 020h]
mov dword ptr [edi + 4], ebp
mov ebp, dword ptr [esp + 024h]
mov dword ptr [edi + 8], ebp
mov edi, dword ptr [ebx]
mov edi, dword ptr [edi + 8]
mov dword ptr [edi + ecx*1 + 01Ch], esi
mov esi, dword ptr [ebx]
lea edi, [esp + 028h]
mov esi, dword ptr [esi + 8]
mov dword ptr [esi + eax*1 + 01Ch], edx
mov edx, dword ptr [ebx]
mov edx, dword ptr [edx + 8]
lea ebp, [edx + ecx*1]
mov ecx, 0Ah
mov esi, ebp
rep movsd
lea esi, [eax + edx*1]
mov ecx, 0Ah
mov edi, ebp
xor ebp, ebp
rep movsd
mov ecx, dword ptr [ebx]
lea esi, [esp + 028h]
mov edi, dword ptr [ecx + 8]
mov ecx, 0Ah
add edi, eax
rep movsd
mov eax, dword ptr [ebx]
cmp dword ptr [eax + 4], ebp
jbe short loc_806925
mov edi, dword ptr [esp + 018h]
mov dword ptr [esp + 054h], ebp
loc_8068d9:
mov eax, dword ptr [eax + 8]
mov edx, dword ptr [esp + 054h]
add eax, edx
xor esi, esi
mov ecx, dword ptr [eax + 4]
test ecx, ecx
jbe short loc_806910
loc_8068eb:
mov edx, dword ptr [eax + 8]
lea ecx, [edx + esi*4]
mov edx, dword ptr [edx + esi*4]
cmp edx, edi
jne short loc_806900
mov edx, dword ptr [esp + 058h]
mov dword ptr [ecx], edx
jmp short loc_806908
loc_806900:
cmp edx, dword ptr [esp + 058h]
jne short loc_806908
mov dword ptr [ecx], edi
loc_806908:
mov ecx, dword ptr [eax + 4]
inc esi
cmp esi, ecx
jb short loc_8068eb
loc_806910:
mov eax, dword ptr [ebx]
mov edx, dword ptr [esp + 054h]
inc ebp
add edx, 028h
mov ecx, dword ptr [eax + 4]
mov dword ptr [esp + 054h], edx
cmp ebp, ecx
jb short loc_8068d9
loc_806925:
mov eax, dword ptr [ebx + 4]
mov edx, dword ptr [ebx]
mov edx, dword ptr [edx + 8]
lea ecx, [eax + eax*4]
inc eax
lea esi, [edx + ecx*8]
mov dword ptr [ebx + 4], eax
mov eax, dword ptr [esi + 4]
test eax, eax
je short loc_806982
xor edi, edi
test eax, eax
jbe short loc_806982
loc_806944:
mov eax, dword ptr [esi + 8]
mov eax, dword ptr [eax + edi*4]
cmp eax, -1
je short loc_80697a
mov ecx, dword ptr [ebx]
lea edx, [eax + eax*4]
mov ecx, dword ptr [ecx + 8]
lea ecx, [ecx + edx*8]
mov edx, dword ptr [ecx + 01Ch]
mov ebp, dword ptr [edx + 4]
inc ebp
mov dword ptr [edx + 4], ebp
mov ecx, dword ptr [ecx + 01Ch]
mov edx, dword ptr [ecx]
mov ebp, dword ptr [ecx + 4]
cmp edx, ebp
jne short loc_80697a
push eax
push ebx
call near ptr _PipelineTopSort
add esp, 8
loc_80697a:
mov eax, dword ptr [esi + 4]
inc edi
cmp edi, eax
jb short loc_806944
loc_806982:
pop edi
pop esi
pop ebp
pop ebx
add esp, 040h
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
