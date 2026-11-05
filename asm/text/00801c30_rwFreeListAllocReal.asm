.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
public __rwFreeListAllocReal
public loc_801c50
public loc_801c65
public loc_801c74
public loc_801c98
public loc_801cbe
public loc_801cc7
public loc_801ccb
public loc_801cdc
public loc_801d3e
public loc_801d44
.text segment byte public use32 'CODE'
__rwFreeListAllocReal:
push ecx
push ebx
push ebp
mov ebp, dword ptr [esp + 010h]
push esi
push edi
xor eax, eax
mov edi, dword ptr [ebp + 010h]
mov ebx, dword ptr [ebp + 8]
lea esi, [ebp + 010h]
mov dword ptr [esp + 010h], ebx
cmp edi, esi
je near ptr loc_801cdc
loc_801c50:
test eax, eax
jne near ptr loc_801d3e
mov ecx, dword ptr [ebp + 4]
xor esi, esi
test ebx, ebx
mov dword ptr [esp + 018h], ecx
jbe short loc_801ccb
loc_801c65:
mov bl, byte ptr [esi + edi*1 + 8]
cmp bl, 0FFh
je near ptr loc_801d44
xor ecx, ecx
loc_801c74:
mov edx, dword ptr [esp + 018h]
test edx, edx
jbe short loc_801cbe
mov edx, 080h
sar edx, cl
db 084h,0D3h ; test bl, dl
je short loc_801c98
mov edx, dword ptr [esp + 018h]
inc ecx
dec edx
cmp ecx, 8
mov dword ptr [esp + 018h], edx
jb short loc_801c74
jmp short loc_801cbe
loc_801c98:
or bl, dl
lea ecx, [ecx + esi*8]
mov byte ptr [esi + edi*1 + 8], bl
imul ecx, dword ptr [ebp]
mov edx, dword ptr [ebp + 0Ch]
mov ebx, dword ptr [esp + 010h]
lea eax, [edx + edi*1]
dec edx
not edx
lea eax, [eax + ebx*1 + 7]
and eax, edx
add eax, ecx
test eax, eax
jne short loc_801cc7
loc_801cbe:
mov ecx, dword ptr [esp + 010h]
inc esi
cmp esi, ecx
jb short loc_801c65
loc_801cc7:
mov ebx, dword ptr [esp + 010h]
loc_801ccb:
mov edi, dword ptr [edi]
lea esi, [ebp + 010h]
cmp edi, esi
jne near ptr loc_801c50
test eax, eax
jne short loc_801d3e
loc_801cdc:
mov eax, dword ptr [ebp + 4]
mov edi, dword ptr [ebp + 0Ch]
imul eax, dword ptr [ebp]
mov edx, dword ptr [esp + 01Ch]
add eax, edi
push edx
mov edx, dword ptr ds:[_RwEngineInstance]
lea ecx, [eax + ebx*1 + 7]
push ecx
call dword ptr [edx + 0134h]
mov edx, eax
add esp, 8
xor eax, eax
test edx, edx
je short loc_801d3e
mov ecx, ebx
lea edi, [edx + 8]
shr ecx, 2
rep stosd
mov ecx, ebx
and ecx, 3
rep stosb
mov eax, dword ptr [esi]
mov dword ptr [edx + 4], esi
mov dword ptr [edx], eax
mov ecx, dword ptr [esi]
mov eax, dword ptr [esp + 010h]
mov dword ptr [ecx + 4], edx
mov dword ptr [esi], edx
mov byte ptr [edx + 8], 080h
mov ebp, dword ptr [ebp + 0Ch]
add edx, ebp
dec ebp
not ebp
lea eax, [edx + eax*1 + 7]
and eax, ebp
loc_801d3e:
pop edi
pop esi
pop ebp
pop ebx
pop ecx
ret
loc_801d44:
sub dword ptr [esp + 018h], 8
jmp near ptr loc_801cbe
db 090h,090h
.text ends
end
