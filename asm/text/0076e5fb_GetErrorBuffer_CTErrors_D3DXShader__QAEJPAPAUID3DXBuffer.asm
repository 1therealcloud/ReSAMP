.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?Create@CBuffer@D3DXCore@@SGJKPAPAV12@@Z:near
public ?GetErrorBuffer@CTErrors@D3DXShader@@QAEJPAPAUID3DXBuffer@@@Z
public loc_76e612
public loc_76e633
public loc_76e63b
public loc_76e65d
public loc_76e65f
.text segment byte public use32 'CODE'
?GetErrorBuffer@CTErrors@D3DXShader@@QAEJPAPAUID3DXBuffer@@@Z:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
test edi, edi
mov esi, ecx
je short loc_76e65d
mov eax, dword ptr [esi + 4]
test eax, eax
jne short loc_76e612
and dword ptr [edi], eax
jmp short loc_76e65d
loc_76e612:
push edi
inc eax
push eax
call near ptr ?Create@CBuffer@D3DXCore@@SGJKPAPAV12@@Z
test eax, eax
jl short loc_76e65f
mov eax, dword ptr [edi]
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 0Ch]
add eax, dword ptr [esi + 4]
and byte ptr [eax], 0
mov edx, dword ptr [esi]
test edx, edx
je short loc_76e65d
push ebx
loc_76e633:
lea esi, [edx + 4]
mov ecx, esi
lea edi, [ecx + 1]
loc_76e63b:
mov bl, byte ptr [ecx]
inc ecx
test bl, bl
jne short loc_76e63b
sub ecx, edi
sub eax, ecx
mov ebx, ecx
shr ecx, 2
mov edi, eax
rep movsd
mov ecx, ebx
and ecx, 3
rep movsb
mov edx, dword ptr [edx]
test edx, edx
jne short loc_76e633
pop ebx
loc_76e65d:
xor eax, eax
loc_76e65f:
pop edi
pop esi
ret 4
.text ends
end
