.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z10RwErrorSetP7RwError:near
extern _Z17_rpGeometryAddRefP10RpGeometry:near
extern _Z8_rwerroriz:near
public _GeometryListInitialize
public loc_74a786
public loc_74a794
public loc_74a7ea
public loc_74a7f4
public loc_74a809
public loc_74a817
public loc_74a823
public loc_74a840
public loc_74a846
.text segment byte public use32 'CODE'
_GeometryListInitialize:
mov eax, dword ptr [esp + 8]
sub esp, 8
xor ecx, ecx
push ebp
lea ebp, [eax + 8]
push esi
push edi
mov eax, dword ptr [ebp]
cmp eax, ebp
je short loc_74a7ea
loc_74a786:
lea edx, [eax - 040h]
inc ecx
test edx, edx
je short loc_74a794
mov eax, dword ptr [eax]
cmp eax, ebp
jne short loc_74a786
loc_74a794:
test ecx, ecx
jle short loc_74a7ea
mov eax, dword ptr ds:[_RwEngineInstance]
lea edi, [ecx*4]
push 03000Fh
push edi
call dword ptr [eax + 0134h]
mov esi, dword ptr [esp + 020h]
add esp, 8
test eax, eax
mov dword ptr [esi], eax
jne short loc_74a7f4
push edi
push 080000013h
mov dword ptr [esp + 014h], 2
call near ptr _Z8_rwerroriz
lea ecx, [esp + 014h]
mov dword ptr [esp + 018h], eax
push ecx
call near ptr _Z10RwErrorSetP7RwError
add esp, 0Ch
xor eax, eax
pop edi
pop esi
pop ebp
add esp, 8
ret
loc_74a7ea:
mov esi, dword ptr [esp + 018h]
mov dword ptr [esi], 0
loc_74a7f4:
mov edx, dword ptr [esi]
push ebx
mov dword ptr [esi + 4], 0
mov ebx, dword ptr [ebp]
cmp ebx, ebp
mov dword ptr [esp + 01Ch], edx
je short loc_74a846
loc_74a809:
mov ecx, dword ptr [esi + 4]
mov edi, dword ptr [ebx - 028h]
xor eax, eax
test ecx, ecx
jle short loc_74a823
mov edx, dword ptr [esi]
loc_74a817:
cmp dword ptr [edx], edi
je short loc_74a840
inc eax
add edx, 4
cmp eax, ecx
jl short loc_74a817
loc_74a823:
push edi
call near ptr _Z17_rpGeometryAddRefP10RpGeometry
mov eax, dword ptr [esp + 020h]
add esp, 4
mov dword ptr [eax], edi
add eax, 4
mov dword ptr [esp + 01Ch], eax
mov eax, dword ptr [esi + 4]
inc eax
mov dword ptr [esi + 4], eax
loc_74a840:
mov ebx, dword ptr [ebx]
cmp ebx, ebp
jne short loc_74a809
loc_74a846:
pop ebx
mov eax, esi
pop edi
pop esi
pop ebp
add esp, 8
ret
.text ends
end
