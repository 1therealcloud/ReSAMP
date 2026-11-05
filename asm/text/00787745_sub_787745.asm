.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_787745
public loc_787797
public loc_7877a3
public loc_7877a6
public loc_7877dc
public loc_787808
public loc_787855
public loc_787894
public loc_7878a2
public loc_7878c0
public loc_78791f
public loc_78795a
public loc_78796d
public loc_787980
public loc_787985
public loc_787987
public loc_78798a
public loc_78798c
public loc_78798e
.text segment byte public use32 'CODE'
sub_787745:
push ebp
mov ebp, esp
sub esp, 014h
push ebx
mov ebx, dword ptr [ebp + 8]
push esi
push edi
mov edi, dword ptr [ebp + 0Ch]
mov eax, dword ptr [edi]
cmp ebx, eax
mov esi, ecx
je near ptr loc_78796d
mov eax, dword ptr [esi + 014h]
mov eax, dword ptr [eax + ebx*4]
cmp dword ptr [eax + 4], -1
jne near ptr loc_78796d
mov ecx, dword ptr [esi + 010h]
mov edx, dword ptr [eax]
mov ecx, dword ptr [ecx + edx*4]
test byte ptr [ecx + 4], 2
je near ptr loc_78796d
mov eax, dword ptr [eax + 02Ch]
mov ecx, dword ptr [esi + 018h]
mov ecx, dword ptr [ecx + eax*4]
mov edx, dword ptr [ecx + 0Ch]
xor eax, eax
test edx, edx
jbe short loc_7877a6
mov edi, dword ptr [ecx + 010h]
loc_787797:
cmp dword ptr [edi], ebx
je short loc_7877a3
inc eax
add edi, 4
cmp eax, edx
jb short loc_787797
loc_7877a3:
mov edi, dword ptr [ebp + 0Ch]
loc_7877a6:
cmp eax, edx
je near ptr loc_78796d
mov ebx, dword ptr [ecx]
and ebx, 0FF000000h
cmp ebx, 010000000h
jne short loc_7877dc
push dword ptr [ebp + 010h]
mov ecx, dword ptr [ecx + 8]
push edi
push dword ptr [ecx + eax*4]
mov ecx, esi
call near ptr sub_787745
test eax, eax
jl near ptr loc_78798e
jmp near ptr loc_78798c
loc_7877dc:
cmp ebx, 011000000h
jne short loc_787808
mov ecx, dword ptr [ecx + 8]
lea edx, [ebp - 014h]
push edx
push edi
push dword ptr [ecx + eax*4]
mov ecx, esi
call near ptr sub_787745
test eax, eax
jl near ptr loc_78798e
fld qword ptr [ebp - 014h]
fchs
jmp near ptr loc_787987
loc_787808:
cmp ebx, 024000000h
jne near ptr loc_7878c0
mov ecx, dword ptr [ecx + 8]
mov ebx, dword ptr [ecx + eax*4]
add edx, eax
mov ecx, dword ptr [ecx + edx*4]
mov dword ptr [ebp - 4], ecx
cmp ebx, ecx
mov ecx, esi
je short loc_7878a2
mov eax, dword ptr [edi]
mov dword ptr [ebp + 0Ch], eax
lea eax, [ebp - 014h]
push eax
lea eax, [ebp + 0Ch]
push eax
push ebx
call near ptr sub_787745
test eax, eax
jl short loc_787855
lea eax, [ebp - 0Ch]
push eax
lea eax, [ebp + 0Ch]
push eax
push dword ptr [ebp - 4]
mov ecx, esi
call near ptr sub_787745
test eax, eax
jge short loc_787894
loc_787855:
cmp dword ptr [edi], -1
jne near ptr loc_78796d
or dword ptr [ebp + 0Ch], 0FFFFFFFFh
lea eax, [ebp - 0Ch]
push eax
lea eax, [ebp + 0Ch]
push eax
push dword ptr [ebp - 4]
mov ecx, esi
call near ptr sub_787745
test eax, eax
jl near ptr loc_78796d
lea eax, [ebp - 014h]
push eax
lea eax, [ebp + 0Ch]
push eax
push ebx
mov ecx, esi
call near ptr sub_787745
test eax, eax
jl near ptr loc_78796d
loc_787894:
fld qword ptr [ebp - 0Ch]
mov eax, dword ptr [ebp + 0Ch]
fadd qword ptr [ebp - 014h]
jmp near ptr loc_787985
loc_7878a2:
push dword ptr [ebp + 010h]
push edi
push ebx
call near ptr sub_787745
test eax, eax
jl near ptr loc_78796d
mov eax, dword ptr [ebp + 010h]
fld qword ptr [eax]
db 0DCh,0C0h ; fadd st(0), st(0)
jmp near ptr loc_78798a
loc_7878c0:
cmp ebx, 025000000h
jne near ptr loc_78796d
mov ecx, dword ptr [ecx + 8]
mov ebx, dword ptr [ecx + eax*4]
add edx, eax
mov ecx, dword ptr [ecx + edx*4]
cmp ebx, ecx
mov dword ptr [ebp - 4], ebx
mov dword ptr [ebp - 8], ecx
je near ptr loc_78796d
mov eax, dword ptr [esi + 014h]
mov ebx, ecx
mov ecx, dword ptr [esi + 010h]
shl ebx, 2
mov eax, dword ptr [ebx + eax*1]
mov edx, dword ptr [eax]
mov ecx, dword ptr [ecx + edx*4]
test byte ptr [ecx + 4], 080h
je short loc_78791f
cmp dword ptr [eax + 4], -1
jne short loc_78791f
mov eax, dword ptr [edi]
mov dword ptr [ebp + 0Ch], eax
lea eax, [ebp - 014h]
push eax
lea eax, [ebp + 0Ch]
push eax
push dword ptr [ebp - 4]
mov ecx, esi
call near ptr sub_787745
test eax, eax
jge short loc_78795a
loc_78791f:
mov ebx, dword ptr [ebp - 4]
mov eax, dword ptr [esi + 014h]
mov edx, dword ptr [esi + 010h]
shl ebx, 2
mov eax, dword ptr [ebx + eax*1]
mov ecx, dword ptr [eax]
mov ecx, dword ptr [edx + ecx*4]
test byte ptr [ecx + 4], 080h
je short loc_78796d
cmp dword ptr [eax + 4], -1
jne short loc_78796d
mov eax, dword ptr [edi]
mov dword ptr [ebp + 0Ch], eax
lea eax, [ebp - 014h]
push eax
lea eax, [ebp + 0Ch]
push eax
push dword ptr [ebp - 8]
mov ecx, esi
call near ptr sub_787745
test eax, eax
jl short loc_78796d
loc_78795a:
mov eax, dword ptr [ebp + 0Ch]
fld qword ptr [ebp - 014h]
mov dword ptr [edi], eax
mov eax, dword ptr [esi + 014h]
mov eax, dword ptr [ebx + eax*1]
fmul qword ptr [eax + 010h]
jmp short loc_787987
loc_78796d:
mov eax, dword ptr [edi]
cmp eax, -1
je short loc_787980
cmp dword ptr [ebp + 8], eax
je short loc_787980
mov eax, 080004005h
jmp short loc_78798e
loc_787980:
mov eax, dword ptr [ebp + 8]
fld1
loc_787985:
mov dword ptr [edi], eax
loc_787987:
mov eax, dword ptr [ebp + 010h]
loc_78798a:
fstp qword ptr [eax]
loc_78798c:
xor eax, eax
loc_78798e:
pop edi
pop esi
pop ebx
leave
ret 0Ch
.text ends
end
