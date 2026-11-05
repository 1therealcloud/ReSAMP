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
public sub_7a70d4
public loc_7a7119
public loc_7a711b
public loc_7a712f
public loc_7a7154
public loc_7a715f
public loc_7a7164
public loc_7a717a
public loc_7a7183
public loc_7a71c2
public loc_7a71c4
public loc_7a71c5
.text segment byte public use32 'CODE'
sub_7a70d4:
push ebp
mov ebp, esp
sub esp, 010h
push ebx
push edi
mov edi, ecx
mov ecx, dword ptr [edi + 098h]
mov eax, dword ptr [edi]
xor ebx, ebx
push ebx
push ebx
push dword ptr [ecx + 0Ch]
lea ecx, [ebp - 010h]
push ecx
push dword ptr [edi + 094h]
mov ecx, edi
call dword ptr [eax + 06Ch]
cmp eax, ebx
jl near ptr loc_7a71c5
push 038h
call near ptr _Znwj
cmp eax, ebx
pop ecx
je short loc_7a7119
mov ecx, eax
call near ptr sub_7851ab
jmp short loc_7a711b
loc_7a7119:
xor eax, eax
loc_7a711b:
cmp eax, ebx
push esi
mov esi, dword ptr [ebp + 8]
mov dword ptr [esi], eax
jne short loc_7a712f
mov eax, 08007000Eh
jmp near ptr loc_7a71c4
loc_7a712f:
push ebx
mov ebx, dword ptr [ebp + 0Ch]
push ebx
mov ecx, ebx
and ecx, 0FFFFFFh
or ecx, 010000000h
push ebx
push ecx
mov ecx, eax
call near ptr sub_785202
test eax, eax
mov ecx, dword ptr [esi]
mov dword ptr [ebp + 8], eax
jge short loc_7a7164
loc_7a7154:
test ecx, ecx
je short loc_7a715f
push 1
call near ptr sub_784bd1
loc_7a715f:
mov eax, dword ptr [ebp + 8]
jmp short loc_7a71c4
loc_7a7164:
push dword ptr [edi + 098h]
call near ptr sub_7854e4
test eax, eax
mov dword ptr [ebp + 8], eax
jge short loc_7a717a
mov ecx, dword ptr [esi]
jmp short loc_7a7154
loc_7a717a:
xor eax, eax
test ebx, ebx
mov dword ptr [ebp + 8], eax
jbe short loc_7a71c2
loc_7a7183:
mov edx, dword ptr [esi]
mov edx, dword ptr [edx + 8]
shl eax, 2
lea ecx, [ebp + eax*1 - 010h]
mov ebx, dword ptr [ecx]
mov dword ptr [eax + edx*1], ebx
mov edx, dword ptr [edi + 098h]
mov edx, dword ptr [edx + 010h]
mov edx, dword ptr [eax + edx*1]
mov ebx, dword ptr [esi]
mov ebx, dword ptr [ebx + 010h]
mov dword ptr [eax + ebx*1], edx
mov edx, dword ptr [edi + 098h]
mov edx, dword ptr [edx + 010h]
mov ecx, dword ptr [ecx]
mov dword ptr [eax + edx*1], ecx
mov eax, dword ptr [ebp + 8]
inc eax
cmp eax, dword ptr [ebp + 0Ch]
mov dword ptr [ebp + 8], eax
jb short loc_7a7183
loc_7a71c2:
xor eax, eax
loc_7a71c4:
pop esi
loc_7a71c5:
pop edi
pop ebx
leave
ret 8
.text ends
end
