.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_72ed80:near
public _ZN11CMemoryHeap4InitEPvjb
public loc_72f220
public loc_72f31c
.text segment byte public use32 'CODE'
_ZN11CMemoryHeap4InitEPvjb:
mov eax, dword ptr [esp + 8]
push ebx
sub eax, 010h
push esi
mov esi, ecx
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr [esi], ecx
add ecx, eax
mov dword ptr [esi + 4], ecx
xor ebx, ebx
mov dword ptr [esi + 040h], ebx
mov dl, 1
mov byte ptr [esi + 03Ch], dl
push edi
or edi, 0FFFFFFFFh
mov dword ptr [esi + 044h], edi
mov byte ptr [ecx + 4], dl
mov ecx, dword ptr [esi + 4]
mov word ptr [ecx + 6], di
mov edx, dword ptr [esi + 4]
mov dword ptr [edx], ebx
mov ecx, dword ptr [esi + 4]
mov edx, dword ptr [esi]
mov dword ptr [ecx + 0Ch], edx
mov ecx, dword ptr [esi]
add eax, -010h
mov dword ptr [ecx], eax
mov edx, dword ptr [esi]
mov byte ptr [edx + 4], bl
mov eax, dword ptr [esi]
mov dword ptr [eax + 0Ch], ebx
lea eax, [esi + 8]
mov dword ptr [esi + 034h], eax
mov dword ptr [esi + 020h], 07FFFFFFFh
lea ecx, [esi + 020h]
mov dword ptr [esi + 018h], ecx
mov edx, dword ptr [eax + 010h]
mov ecx, dword ptr [esi]
mov dword ptr [ecx + 010h], edx
mov edx, dword ptr [eax + 010h]
mov dword ptr [edx + 014h], ecx
mov dword ptr [ecx + 014h], eax
mov dword ptr [eax + 010h], ecx
cmp byte ptr [esp + 018h], bl
je near ptr loc_72f31c
push 0F00h
mov ecx, esi
mov dword ptr [esi + 038h], ebx
call near ptr sub_72ed80
mov dword ptr [esi + 038h], eax
mov edx, 0B4h
mov eax, 020h
push ebp
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_72f220:
mov ecx, dword ptr [esi + 038h]
lea edi, [edx - 0B4h]
add ecx, edi
lea ebp, [ecx + 018h]
mov dword ptr [ecx + 010h], ebp
mov dword ptr [ecx + 02Ch], ecx
mov dword ptr [ecx + 034h], ebx
mov dword ptr [ecx + 038h], ebx
lea ebp, [eax - 010h]
mov dword ptr [ecx + 030h], ebp
mov ecx, dword ptr [esi + 038h]
lea ecx, [edi + ecx*1 + 03Ch]
mov dword ptr [ecx + 030h], eax
mov dword ptr [ecx + 02Ch], ecx
mov dword ptr [ecx + 034h], ebx
mov dword ptr [ecx + 038h], ebx
lea edi, [ecx + 018h]
mov dword ptr [ecx + 010h], edi
mov ecx, dword ptr [esi + 038h]
lea ecx, [edx + ecx*1 - 03Ch]
lea edi, [ecx + 018h]
mov dword ptr [ecx + 010h], edi
mov dword ptr [ecx + 02Ch], ecx
mov dword ptr [ecx + 034h], ebx
mov dword ptr [ecx + 038h], ebx
lea edi, [eax + 010h]
mov dword ptr [ecx + 030h], edi
mov ecx, dword ptr [esi + 038h]
add ecx, edx
lea edi, [ecx + 018h]
mov dword ptr [ecx + 010h], edi
mov dword ptr [ecx + 02Ch], ecx
mov dword ptr [ecx + 034h], ebx
mov dword ptr [ecx + 038h], ebx
lea edi, [eax + 020h]
mov dword ptr [ecx + 030h], edi
mov ecx, dword ptr [esi + 038h]
lea ecx, [edx + ecx*1 + 03Ch]
lea edi, [ecx + 018h]
mov dword ptr [ecx + 010h], edi
mov dword ptr [ecx + 02Ch], ecx
mov dword ptr [ecx + 034h], ebx
mov dword ptr [ecx + 038h], ebx
lea edi, [eax + 030h]
mov dword ptr [ecx + 030h], edi
mov ecx, dword ptr [esi + 038h]
lea ecx, [edx + ecx*1 + 078h]
lea edi, [ecx + 018h]
mov dword ptr [ecx + 010h], edi
mov dword ptr [ecx + 02Ch], ecx
mov dword ptr [ecx + 034h], ebx
mov dword ptr [ecx + 038h], ebx
lea edi, [eax + 040h]
mov dword ptr [ecx + 030h], edi
mov ecx, dword ptr [esi + 038h]
lea ecx, [edx + ecx*1 + 0B4h]
lea edi, [ecx + 018h]
mov dword ptr [ecx + 010h], edi
lea edi, [eax + 050h]
mov dword ptr [ecx + 030h], edi
mov dword ptr [ecx + 02Ch], ecx
mov dword ptr [ecx + 034h], ebx
mov dword ptr [ecx + 038h], ebx
mov ecx, dword ptr [esi + 038h]
lea ecx, [edx + ecx*1 + 0F0h]
lea edi, [ecx + 018h]
mov dword ptr [ecx + 010h], edi
lea edi, [eax + 060h]
add eax, 080h
add edx, 01E0h
cmp eax, 0420h
mov dword ptr [ecx + 02Ch], ecx
mov dword ptr [ecx + 030h], edi
mov dword ptr [ecx + 034h], ebx
mov dword ptr [ecx + 038h], ebx
jl near ptr loc_72f220
pop ebp
loc_72f31c:
pop edi
pop esi
pop ebx
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
