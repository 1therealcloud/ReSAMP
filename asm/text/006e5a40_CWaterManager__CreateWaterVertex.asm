.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CWaterLevel11m_aVerticesE:byte
extern _ZN11CWaterLevel21m_nNumOfWaterVerticesE:byte
extern unk_859a90:byte
extern unk_859a94:byte
extern unk_c22912:byte
extern unk_c22914:byte
public CWaterManager__CreateWaterVertex
public loc_6e5a79
public loc_6e5a7d
public loc_6e5ab3
public loc_6e5aef
public loc_6e5af3
public loc_6e5b29
public loc_6e5b40
public loc_6e5b5d
public loc_6e5b65
public loc_6e5ba8
.text segment byte public use32 'CODE'
CWaterManager__CreateWaterVertex:
fild dword ptr [esp + 4]
push ebx
push esi
xor edx, edx
fcomp dword ptr ds:[unk_859a90]
push edi
fnstsw ax
test ah, 041h
jp short loc_6e5a79
mov ebx, 0FFFFF448h
mov dword ptr [esp + 010h], ebx
mov dword ptr [esp + 018h], edx
mov dword ptr [esp + 01Ch], 03F800000h
mov dword ptr [esp + 020h], edx
mov byte ptr [esp + 025h], dl
mov byte ptr [esp + 024h], dl
jmp short loc_6e5a7d
loc_6e5a79:
mov ebx, dword ptr [esp + 010h]
loc_6e5a7d:
fild dword ptr [esp + 010h]
fcomp dword ptr ds:[unk_859a94]
fnstsw ax
test ah, 1
jne short loc_6e5ab3
mov ebx, 0BB8h
mov dword ptr [esp + 018h], 0
mov dword ptr [esp + 01Ch], 03F800000h
mov dword ptr [esp + 020h], 0
mov byte ptr [esp + 025h], dl
mov byte ptr [esp + 024h], dl
loc_6e5ab3:
fild dword ptr [esp + 014h]
fcomp dword ptr ds:[unk_859a90]
fnstsw ax
test ah, 041h
jp short loc_6e5aef
mov edi, 0FFFFF448h
mov dword ptr [esp + 014h], edi
mov dword ptr [esp + 018h], 0
mov dword ptr [esp + 01Ch], 03F800000h
mov dword ptr [esp + 020h], 0
mov byte ptr [esp + 025h], dl
mov byte ptr [esp + 024h], dl
jmp short loc_6e5af3
loc_6e5aef:
mov edi, dword ptr [esp + 014h]
loc_6e5af3:
fild dword ptr [esp + 014h]
fcomp dword ptr ds:[unk_859a94]
fnstsw ax
test ah, 1
jne short loc_6e5b29
mov edi, 0BB8h
mov dword ptr [esp + 018h], 0
mov dword ptr [esp + 01Ch], 03F800000h
mov dword ptr [esp + 020h], 0
mov byte ptr [esp + 025h], dl
mov byte ptr [esp + 024h], dl
loc_6e5b29:
mov ecx, dword ptr ds:[_ZN11CWaterLevel21m_nNumOfWaterVerticesE]
xor esi, esi
cmp ecx, edx
jle short loc_6e5b65
mov edx, offset unk_c22912
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_6e5b40:
movsx eax, word ptr [edx - 2]
cmp eax, ebx
jne short loc_6e5b5d
movsx eax, word ptr [edx]
cmp eax, edi
jne short loc_6e5b5d
fld dword ptr [edx + 2]
fcomp dword ptr [esp + 018h]
fnstsw ax
test ah, 044h
jnp short loc_6e5ba8
loc_6e5b5d:
inc esi
add edx, 014h
cmp esi, ecx
jl short loc_6e5b40
loc_6e5b65:
lea eax, [ecx + ecx*4]
shl eax, 2
mov word ptr [eax + _ZN11CWaterLevel11m_aVerticesE], bx
mov word ptr [eax + unk_c22912], di
lea edx, [eax + unk_c22914]
mov eax, dword ptr [esp + 018h]
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 01Ch]
mov dword ptr [edx + 4], eax
mov eax, dword ptr [esp + 020h]
mov dword ptr [edx + 8], eax
mov eax, dword ptr [esp + 024h]
pop edi
inc ecx
pop esi
mov dword ptr [edx + 0Ch], eax
mov dword ptr ds:[_ZN11CWaterLevel21m_nNumOfWaterVerticesE], ecx
lea eax, [ecx - 1]
pop ebx
ret
loc_6e5ba8:
pop edi
mov eax, esi
pop esi
pop ebx
ret
db 090h,090h
.text ends
end
