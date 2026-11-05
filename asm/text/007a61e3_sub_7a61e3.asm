.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7b3d6d:near
public sub_7a61e3
public loc_7a622e
public loc_7a6266
public loc_7a62b0
.text segment byte public use32 'CODE'
sub_7a61e3:
push ebp
mov ebp, esp
sub esp, 04Ch
push ebx
push esi
mov esi, ecx
mov eax, dword ptr [esi + 098h]
mov ecx, dword ptr [eax + 0Ch]
mov ebx, dword ptr [eax + 8]
push edi
mov edi, dword ptr [eax]
push 0
mov dword ptr [ebp - 8], ecx
mov ecx, dword ptr [eax + 010h]
mov eax, dword ptr [esi]
push 0
mov dword ptr [ebp - 0Ch], ecx
push 4
lea ecx, [ebp - 02Ch]
push ecx
push dword ptr [esi + 094h]
mov ecx, esi
and edi, 0FFFFFFh
call dword ptr [eax + 06Ch]
test eax, eax
jl near ptr loc_7a62b0
and dword ptr [ebp - 4], 0
loc_7a622e:
mov edx, dword ptr [ebp - 4]
mov ecx, dword ptr [esi + 0134h]
mov eax, edx
shl eax, 2
cmp edx, dword ptr [ebp - 8]
mov dword ptr [ebp + eax*1 - 03Ch], ecx
mov ecx, dword ptr [esi + 0138h]
mov dword ptr [ebp + eax*1 - 04Ch], ecx
jae short loc_7a6266
mov ecx, dword ptr [ebp - 0Ch]
mov ecx, dword ptr [eax + ecx*1]
mov edx, dword ptr [esi + 014h]
mov ecx, dword ptr [edx + ecx*4]
mov ecx, dword ptr [ecx + 0Ch]
mov ecx, dword ptr [ebp + ecx*4 - 02Ch]
mov dword ptr [ebp + eax*1 - 01Ch], ecx
loc_7a6266:
inc dword ptr [ebp - 4]
cmp dword ptr [ebp - 4], 4
jb short loc_7a622e
xor eax, eax
push eax
push 01000000h
push eax
push edi
push eax
lea eax, [ebx + edi*4]
push eax
push ebx
push dword ptr [ebp - 8]
lea eax, [ebp - 01Ch]
push eax
push 2
mov ecx, esi
call near ptr sub_7b3d6d
xor eax, eax
push eax
push eax
push eax
push edi
lea eax, [ebp - 03Ch]
push eax
lea eax, [ebp - 04Ch]
push eax
lea eax, [ebp - 01Ch]
push eax
push dword ptr [ebp - 8]
mov ecx, esi
push dword ptr [ebp - 0Ch]
push 058h
call near ptr sub_7b3d6d
loc_7a62b0:
pop edi
pop esi
pop ebx
leave
ret
.text ends
end
