.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _PipelineCalcNumUniqueClusters
public loc_805968
public loc_805978
public loc_805984
public loc_805990
public loc_805996
public loc_8059b0
public loc_8059b4
.text segment byte public use32 'CODE'
_PipelineCalcNumUniqueClusters:
sub esp, 8
mov eax, dword ptr [esp + 0Ch]
push ebx
push ebp
push esi
mov eax, dword ptr [eax + 4]
push edi
xor edi, edi
mov dword ptr [esp + 014h], eax
mov dword ptr [esp + 010h], edi
loc_805968:
mov ebp, edi
or edi, 0FFFFFFFFh
test eax, eax
jbe short loc_8059b0
mov ecx, dword ptr [esp + 01Ch]
mov ebx, dword ptr [ecx + 8]
loc_805978:
mov ecx, dword ptr [ebx]
mov esi, dword ptr [ecx + 020h]
test esi, esi
jbe short loc_805996
mov edx, dword ptr [ecx + 024h]
loc_805984:
mov ecx, dword ptr [edx]
cmp ecx, ebp
jbe short loc_805990
cmp ecx, edi
jae short loc_805990
mov edi, ecx
loc_805990:
add edx, 0Ch
dec esi
jne short loc_805984
loc_805996:
add ebx, 028h
dec eax
jne short loc_805978
mov eax, dword ptr [esp + 010h]
cmp edi, -1
je short loc_8059b4
inc eax
mov dword ptr [esp + 010h], eax
mov eax, dword ptr [esp + 014h]
jmp short loc_805968
loc_8059b0:
mov eax, dword ptr [esp + 010h]
loc_8059b4:
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
db 090h,090h,090h,090h
.text ends
end
