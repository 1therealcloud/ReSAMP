.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?RegisterHash@D3DXShader@@YGIPBD@Z:near
extern _Znwj:near
public ?AddElement@CFragmentRegisterAllocator@D3DXShader@@QAEJPBDII@
public loc_771661
public loc_7716bf
public loc_7716c1
public loc_7716c5
public loc_7716cc
public loc_7716d7
.text segment byte public use32 'CODE'
?AddElement@CFragmentRegisterAllocator@D3DXShader@@QAEJPBDII@:
push ebp
mov ebp, esp
push ecx
push ecx
push dword ptr [ebp + 8]
mov dword ptr [ebp - 4], ecx
call near ptr ?RegisterHash@D3DXShader@@YGIPBD@Z
mov dword ptr [ebp - 8], eax
mov eax, dword ptr [ebp + 8]
lea ecx, [eax + 1]
loc_771661:
mov dl, byte ptr [eax]
inc eax
test dl, dl
jne short loc_771661
push ebx
sub eax, ecx
push esi
lea esi, [eax + 1]
push esi
call near ptr _Znwj
mov ebx, eax
test ebx, ebx
pop ecx
je short loc_7716c5
mov ecx, esi
mov esi, dword ptr [ebp + 8]
mov eax, ecx
push edi
shr ecx, 2
mov edi, ebx
rep movsd
mov ecx, eax
and ecx, 3
push 024h
rep movsb
call near ptr _Znwj
test eax, eax
pop ecx
pop edi
je short loc_7716bf
mov edx, dword ptr [ebp - 8]
mov ecx, dword ptr [ebp - 4]
mov ecx, dword ptr [ecx + edx*4]
mov edx, dword ptr [ebp + 0Ch]
and dword ptr [eax + 0Ch], 0
mov dword ptr [eax + 4], edx
mov edx, dword ptr [ebp + 010h]
mov dword ptr [eax], ebx
mov dword ptr [eax + 8], edx
mov dword ptr [eax + 020h], ecx
jmp short loc_7716c1
loc_7716bf:
xor eax, eax
loc_7716c1:
test eax, eax
jne short loc_7716cc
loc_7716c5:
mov eax, 08007000Eh
jmp short loc_7716d7
loc_7716cc:
mov ecx, dword ptr [ebp - 4]
mov edx, dword ptr [ebp - 8]
mov dword ptr [ecx + edx*4], eax
xor eax, eax
loc_7716d7:
pop esi
pop ebx
leave
ret 0Ch
.text ends
end
