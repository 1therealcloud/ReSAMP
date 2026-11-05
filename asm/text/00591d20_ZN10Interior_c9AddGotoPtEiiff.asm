.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10Interior_c13GetTileCentreEffP5RwV3d:near
extern sub_5918e0:near
public _ZN10Interior_c9AddGotoPtEiiff
public loc_591d68
public loc_591d7a
public loc_591e22
public loc_591e25
public loc_591e2b
public loc_591e2c
.text segment byte public use32 'CODE'
_ZN10Interior_c9AddGotoPtEiiff:
sub esp, 0Ch
push esi
mov esi, ecx
cmp byte ptr [esi + 040Ch], 010h
jge near ptr loc_591e2c
mov eax, dword ptr [esi + 014h]
movzx ecx, byte ptr [eax + 2]
push ebx
mov ebx, dword ptr [esp + 018h]
cmp ebx, ecx
mov ecx, dword ptr [esp + 01Ch]
jge short loc_591d68
movzx edx, byte ptr [eax + 3]
cmp ecx, edx
jge short loc_591d68
test ebx, ebx
jl short loc_591d68
test ecx, ecx
jl short loc_591d68
mov eax, ebx
imul eax, eax, 01Eh
add eax, ecx
movzx eax, byte ptr [eax + esi*1 + 068h]
cmp eax, 3
je short loc_591d7a
loc_591d68:
push ecx
push ebx
mov ecx, esi
call near ptr sub_5918e0
cmp eax, 7
jne near ptr loc_591e2b
loc_591d7a:
fild dword ptr [esp + 01Ch]
lea ecx, [esp + 8]
push ecx
sub esp, 8
fadd dword ptr [esp + 030h]
mov ecx, esi
fstp dword ptr [esp + 4]
fild dword ptr [esp + 024h]
fadd dword ptr [esp + 02Ch]
fstp dword ptr [esp]
call near ptr _ZN10Interior_c13GetTileCentreEffP5RwV3d
movsx edx, byte ptr [esi + 040Ch]
mov ecx, dword ptr [esp + 8]
shl edx, 4
lea eax, [edx + esi*1 + 0414h]
mov dword ptr [eax], ecx
mov edx, dword ptr [esp + 0Ch]
mov dword ptr [eax + 4], edx
mov ecx, dword ptr [esp + 010h]
mov dword ptr [eax + 8], ecx
movsx edx, byte ptr [esi + 040Ch]
mov eax, dword ptr [esp + 01Ch]
add edx, 041h
shl edx, 4
mov byte ptr [edx + esi*1], bl
movsx ecx, byte ptr [esi + 040Ch]
shl ecx, 4
test ebx, ebx
mov byte ptr [ecx + esi*1 + 0411h], al
jl short loc_591e25
test eax, eax
jl short loc_591e25
mov ecx, dword ptr [esi + 014h]
movzx edx, byte ptr [ecx + 2]
push edi
lea edi, [ebx + 1]
cmp edi, edx
pop edi
jg short loc_591e25
movzx ecx, byte ptr [ecx + 3]
lea edx, [eax + 1]
cmp edx, ecx
jg short loc_591e25
imul ebx, ebx, 01Eh
add ebx, eax
mov al, byte ptr [ebx + esi*1 + 068h]
cmp al, 3
lea ebx, [ebx + esi*1 + 068h]
je short loc_591e22
test al, al
jne short loc_591e25
loc_591e22:
mov byte ptr [ebx], 4
loc_591e25:
inc byte ptr [esi + 040Ch]
loc_591e2b:
pop ebx
loc_591e2c:
pop esi
add esp, 0Ch
ret 010h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
