.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZNK11CMemoryHeap14IntegrityCheckEv
public loc_72e8f0
public loc_72e8f7
public loc_72e908
public loc_72e910
public loc_72e917
public loc_72e91d
public loc_72e933
public loc_72e958
public loc_72e962
public loc_72e970
public loc_72e977
.text segment byte public use32 'CODE'
_ZNK11CMemoryHeap14IntegrityCheckEv:
mov edx, ecx
mov eax, dword ptr [edx + 018h]
lea ecx, [edx + 020h]
sub esp, 050h
cmp eax, ecx
je short loc_72e8f7
nop
loc_72e8f0:
mov eax, dword ptr [eax + 010h]
cmp eax, ecx
jne short loc_72e8f0
loc_72e8f7:
mov eax, dword ptr [edx + 038h]
test eax, eax
push esi
push edi
je short loc_72e91d
lea ecx, [eax + 018h]
mov esi, 040h
loc_72e908:
mov eax, dword ptr [ecx - 8]
cmp eax, ecx
je short loc_72e917
nop
loc_72e910:
mov eax, dword ptr [eax + 010h]
cmp eax, ecx
jne short loc_72e910
loc_72e917:
add ecx, 03Ch
dec esi
jne short loc_72e908
loc_72e91d:
xor eax, eax
mov ecx, 014h
lea edi, [esp + 8]
rep stosd
mov eax, dword ptr [edx]
mov edx, dword ptr [edx + 4]
cmp eax, edx
je short loc_72e962
loc_72e933:
mov cl, byte ptr [eax + 4]
test cl, cl
je short loc_72e958
mov cx, word ptr [eax + 6]
cmp cx, -1
je short loc_72e958
mov esi, dword ptr [eax]
movsx ecx, cx
mov edi, dword ptr [esp + ecx*4 + 8]
lea ecx, [esp + ecx*4 + 8]
add esi, 010h
add edi, esi
mov dword ptr [ecx], edi
loc_72e958:
mov ecx, dword ptr [eax]
lea eax, [eax + ecx*1 + 010h]
cmp eax, edx
jne short loc_72e933
loc_72e962:
mov eax, dword ptr [edx + 0Ch]
test eax, eax
pop edi
pop esi
je short loc_72e977
jmp short loc_72e970
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_72e970:
mov eax, dword ptr [eax + 0Ch]
test eax, eax
jne short loc_72e970
loc_72e977:
add esp, 050h
ret
db 090h,090h,090h,090h,090h
.text ends
end
