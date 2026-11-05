.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Znwj:near
extern sub_784bd1:near
extern sub_7851ab:near
extern sub_785202:near
extern sub_7854e4:near
extern sub_7ad316:near
extern unk_87fb18:byte
extern unk_87fb78:byte
public sub_79ef3f
public loc_79efd5
public loc_79f010
public loc_79f02a
public loc_79f041
public loc_79f043
public loc_79f053
public loc_79f067
public loc_79f06c
public loc_79f0b6
public loc_79f0ee
public loc_79f0f9
public loc_79f121
public loc_79f138
public loc_79f13f
public loc_79f14c
public loc_79f15d
public loc_79f16b
public loc_79f16f
public loc_79f17c
.text segment byte public use32 'CODE'
sub_79ef3f:
push ebp
mov ebp, esp
sub esp, 0108h
push ebx
push esi
push edi
mov edi, ecx
mov eax, dword ptr [edi + 098h]
xor ebx, ebx
mov dword ptr [ebp - 010h], ebx
mov dword ptr [ebp - 028h], ebx
mov dword ptr [ebp - 024h], 1
mov dword ptr [ebp - 020h], 2
mov dword ptr [ebp - 01Ch], 3
mov esi, dword ptr [eax]
and esi, 0FFFFFFh
push esi
lea ecx, [ebp - 028h]
push ecx
lea ecx, [ebp - 0108h]
push ecx
lea ecx, [ebp - 010h]
push ecx
lea ecx, [ebp - 068h]
push ecx
push offset unk_87fb18
push eax
mov ecx, edi
mov dword ptr [ebp - 8], ebx
call near ptr sub_7ad316
test eax, eax
je short loc_79efd5
push esi
lea eax, [ebp - 028h]
push eax
lea eax, [ebp - 0108h]
push eax
lea eax, [ebp - 010h]
push eax
lea eax, [ebp - 068h]
push eax
push offset unk_87fb78
push dword ptr [edi + 098h]
mov ecx, edi
call near ptr sub_7ad316
test eax, eax
mov dword ptr [ebp - 8], 1
jne near ptr loc_79f16b
loc_79efd5:
and dword ptr [ebp - 018h], 0
cmp dword ptr [ebp - 8], 0
je short loc_79f02a
mov eax, dword ptr [edi + 014h]
mov edx, dword ptr [ebp - 0108h]
mov edx, dword ptr [eax + edx*4]
mov ebx, dword ptr [ebp - 0F8h]
mov ecx, dword ptr [edi + 010h]
mov eax, dword ptr [eax + ebx*4]
mov edx, dword ptr [edx]
mov edx, dword ptr [ecx + edx*4]
mov eax, dword ptr [eax]
mov ecx, dword ptr [ecx + eax*4]
mov ecx, dword ptr [ecx + 4]
test ch, 1
je short loc_79f010
mov dword ptr [ebp - 018h], 1
loc_79f010:
mov eax, 0180h
test dword ptr [edx + 4], eax
je short loc_79f02a
db 085h,0C8h ; test eax, ecx
je short loc_79f02a
mov dword ptr [ebp - 4], 1
jmp near ptr loc_79f17c
loc_79f02a:
push 038h
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_79f041
mov ecx, eax
call near ptr sub_7851ab
mov ebx, eax
jmp short loc_79f043
loc_79f041:
xor ebx, ebx
loc_79f043:
test ebx, ebx
jne short loc_79f053
mov dword ptr [ebp - 4], 08007000Eh
jmp near ptr loc_79f17c
loc_79f053:
mov eax, esi
and eax, 0FFFFFFh
cmp dword ptr [ebp - 8], 0
je short loc_79f067
or eax, 0F6000000h
jmp short loc_79f06c
loc_79f067:
or eax, 0F5000000h
loc_79f06c:
push 0
push esi
lea ecx, [esi + esi*2]
push ecx
push eax
mov ecx, ebx
call near ptr sub_785202
test eax, eax
mov dword ptr [ebp - 4], eax
jl near ptr loc_79f16f
push dword ptr [edi + 098h]
mov ecx, ebx
call near ptr sub_7854e4
test eax, eax
mov dword ptr [ebp - 4], eax
jl near ptr loc_79f16f
and dword ptr [ebp - 8], 0
test esi, esi
jbe short loc_79f121
mov eax, esi
shl eax, 3
mov dword ptr [ebp - 014h], eax
mov eax, esi
shl eax, 2
mov dword ptr [ebp - 0Ch], eax
loc_79f0b6:
mov ecx, dword ptr [edi + 098h]
mov eax, dword ptr [ebp - 8]
mov ecx, dword ptr [ecx + 010h]
mov edx, dword ptr [ebx + 010h]
shl eax, 2
cmp dword ptr [ebp - 018h], 0
mov ecx, dword ptr [eax + ecx*1]
mov dword ptr [eax + edx*1], ecx
mov edx, dword ptr [ebx + 8]
lea ecx, [ebp + eax*1 - 0F8h]
mov dword ptr [ebp - 4], ecx
je short loc_79f0ee
mov ecx, dword ptr [ecx]
mov dword ptr [eax + edx*1], ecx
mov ecx, dword ptr [ebp - 4]
mov ecx, dword ptr [ecx - 010h]
jmp short loc_79f0f9
loc_79f0ee:
mov ecx, dword ptr [ecx - 010h]
mov dword ptr [eax + edx*1], ecx
mov ecx, dword ptr [ebp - 4]
mov ecx, dword ptr [ecx]
loc_79f0f9:
mov edx, dword ptr [ebp - 0Ch]
mov eax, dword ptr [ebx + 8]
inc dword ptr [ebp - 8]
add dword ptr [ebp - 0Ch], 4
mov dword ptr [edx + eax*1], ecx
mov ecx, dword ptr [ebp - 4]
mov edx, dword ptr [ebp - 014h]
mov eax, dword ptr [ebx + 8]
mov ecx, dword ptr [ecx + 010h]
add dword ptr [ebp - 014h], 4
cmp dword ptr [ebp - 8], esi
mov dword ptr [edx + eax*1], ecx
jb short loc_79f0b6
loc_79f121:
mov eax, dword ptr [edi]
push 0
push ebx
mov ecx, edi
call dword ptr [eax + 024h]
test eax, eax
je short loc_79f138
mov dword ptr [ebp - 4], 1
jmp short loc_79f16f
loc_79f138:
xor eax, eax
cmp dword ptr [ebp - 010h], eax
jbe short loc_79f14c
loc_79f13f:
mov ecx, dword ptr [ebp + eax*4 - 068h]
and dword ptr [ecx], 0
inc eax
cmp eax, dword ptr [ebp - 010h]
jb short loc_79f13f
loc_79f14c:
mov ecx, dword ptr [edi + 098h]
test ecx, ecx
je short loc_79f15d
push 1
call near ptr sub_784bd1
loc_79f15d:
mov eax, dword ptr [edi + 094h]
mov ecx, dword ptr [edi + 018h]
mov dword ptr [ecx + eax*4], ebx
xor ebx, ebx
loc_79f16b:
and dword ptr [ebp - 4], 0
loc_79f16f:
test ebx, ebx
je short loc_79f17c
push 1
mov ecx, ebx
call near ptr sub_784bd1
loc_79f17c:
mov eax, dword ptr [ebp - 4]
pop edi
pop esi
pop ebx
leave
ret
.text ends
end
