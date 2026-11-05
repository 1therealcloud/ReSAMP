.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern unk_c9bc60:byte
public _PipelineNodeDestroy
public loc_8050e3
public loc_805100
public loc_805119
public loc_805136
public loc_80514f
public loc_80516b
public loc_805189
public loc_8051d3
public loc_80521a
public loc_80523a
public loc_80524b
public loc_805288
public loc_805292
public loc_80529f
public loc_8052b7
public loc_8052ba
public loc_8052c4
public loc_8052d0
.text segment byte public use32 'CODE'
_PipelineNodeDestroy:
push ebx
mov ebx, dword ptr [esp + 0Ch]
push ebp
push esi
mov eax, dword ptr [ebx]
mov esi, dword ptr [esp + 010h]
push edi
xor edi, edi
cmp eax, edi
jne short loc_80514f
mov eax, dword ptr [esi]
mov eax, dword ptr [eax + 014h]
cmp eax, edi
je short loc_8050e3
push esi
call eax
add esp, 4
loc_8050e3:
mov eax, dword ptr [esi]
mov edx, dword ptr [eax + 03Ch]
dec edx
mov dword ptr [eax + 03Ch], edx
mov eax, dword ptr [esi]
cmp dword ptr [eax + 03Ch], edi
jne short loc_805119
mov ecx, dword ptr [eax + 0Ch]
cmp ecx, edi
je short loc_805100
push eax
call ecx
add esp, 4
loc_805100:
mov eax, dword ptr [esi]
cmp dword ptr [eax + 038h], edi
je short loc_805119
mov ecx, dword ptr ds:[_RwEngineInstance]
push eax
call dword ptr [ecx + 0138h]
add esp, 4
mov dword ptr [esi], edi
loc_805119:
mov eax, dword ptr [esi + 020h]
cmp eax, edi
je short loc_805136
mov edx, dword ptr ds:[_RwEngineInstance]
push eax
call dword ptr [edx + 0138h]
add esp, 4
mov dword ptr [esi + 020h], edi
mov dword ptr [esi + 024h], edi
loc_805136:
mov ecx, 0Ah
xor eax, eax
mov edi, esi
rep stosd
mov eax, dword ptr [ebx + 4]
pop edi
dec eax
mov dword ptr [ebx + 4], eax
mov eax, esi
pop esi
pop ebp
pop ebx
ret
loc_80514f:
mov eax, dword ptr [esi + 020h]
cmp eax, edi
je short loc_80516b
push eax
mov eax, dword ptr ds:[_RwEngineInstance]
call dword ptr [eax + 0138h]
add esp, 4
mov dword ptr [esi + 020h], edi
mov dword ptr [esi + 024h], edi
loc_80516b:
mov eax, dword ptr [esi]
cmp dword ptr [eax + 03Ch], edi
jne short loc_805189
cmp dword ptr [eax + 038h], edi
je short loc_805189
mov ecx, dword ptr ds:[_RwEngineInstance]
push eax
call dword ptr [ecx + 0138h]
add esp, 4
mov dword ptr [esi], edi
loc_805189:
mov ecx, dword ptr [ebx + 8]
mov edx, esi
sub edx, ecx
mov eax, 066666667h
imul edx
sar edx, 4
mov eax, edx
shr eax, 01Fh
add edx, eax
mov ebp, edx
mov edx, dword ptr [ebx + 4]
dec edx
cmp ebp, edx
jae near ptr loc_8052d0
mov eax, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr ds:[unk_c9bc60]
mov eax, dword ptr [edx + eax*1 + 038h]
mov edx, ebp
shl edx, 7
lea eax, [eax + eax*4]
add ecx, edx
mov edx, ebp
lea edi, [ecx + eax*8]
lea eax, [edi + 080h]
loc_8051d3:
mov ecx, 020h
mov esi, eax
rep movsd
mov ecx, dword ptr [ebx + 4]
mov edi, eax
add eax, 080h
inc edx
dec ecx
cmp edx, ecx
jb short loc_8051d3
mov edx, dword ptr ds:[_RwEngineInstance]
mov eax, dword ptr ds:[unk_c9bc60]
mov esi, dword ptr [ebx + 4]
mov ecx, dword ptr [eax + edx*1 + 038h]
mov edx, dword ptr [ebx + 8]
lea eax, [ecx*8]
sub eax, ecx
dec esi
cmp ebp, esi
lea ecx, [eax + eax*2]
lea ecx, [edx + ecx*8]
mov edx, ebp
lea eax, [ecx + 0Ch]
jae short loc_80523a
loc_80521a:
mov esi, eax
mov edi, dword ptr [esi]
mov dword ptr [ecx], edi
mov edi, dword ptr [esi + 4]
mov dword ptr [ecx + 4], edi
mov esi, dword ptr [esi + 8]
mov dword ptr [ecx + 8], esi
mov esi, dword ptr [ebx + 4]
mov ecx, eax
add eax, 0Ch
inc edx
dec esi
cmp edx, esi
jb short loc_80521a
loc_80523a:
mov eax, dword ptr [ebx + 4]
mov edx, ebp
dec eax
cmp ebp, eax
jae short loc_805288
lea eax, [ebp + ebp*4]
shl eax, 3
loc_80524b:
mov ecx, dword ptr [ebx + 8]
lea esi, [eax + ecx*1 + 028h]
lea edi, [eax + ecx*1]
mov ecx, 0Ah
rep movsd
mov ecx, dword ptr [ebx + 8]
mov esi, dword ptr [ecx + eax*1 + 8]
lea ecx, [ecx + eax*1 + 8]
add esi, -080h
mov dword ptr [ecx], esi
mov ecx, dword ptr [ebx + 8]
mov edi, dword ptr [ecx + eax*1 + 01Ch]
lea ecx, [ecx + eax*1 + 01Ch]
add edi, -0Ch
inc edx
mov dword ptr [ecx], edi
mov ecx, dword ptr [ebx + 4]
add eax, 028h
dec ecx
cmp edx, ecx
jb short loc_80524b
loc_805288:
mov edx, dword ptr [ebx + 4]
xor edi, edi
dec edx
je short loc_8052d0
xor esi, esi
loc_805292:
mov eax, dword ptr [ebx + 8]
xor edx, edx
mov ecx, dword ptr [esi + eax*1 + 4]
test ecx, ecx
jbe short loc_8052c4
loc_80529f:
mov eax, dword ptr [esi + eax*1 + 8]
lea ecx, [eax + edx*4]
mov eax, dword ptr [eax + edx*4]
cmp eax, ebp
jb short loc_8052ba
jne short loc_8052b7
mov dword ptr [ecx], 0FFFFFFFFh
jmp short loc_8052ba
loc_8052b7:
dec eax
mov dword ptr [ecx], eax
loc_8052ba:
mov eax, dword ptr [ebx + 8]
inc edx
cmp edx, dword ptr [esi + eax*1 + 4]
jb short loc_80529f
loc_8052c4:
mov ecx, dword ptr [ebx + 4]
inc edi
add esi, 028h
dec ecx
cmp edi, ecx
jb short loc_805292
loc_8052d0:
mov eax, dword ptr [ebx + 4]
mov esi, dword ptr [esp + 014h]
dec eax
pop edi
mov dword ptr [ebx + 4], eax
mov eax, esi
pop esi
pop ebp
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
