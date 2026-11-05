.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?Create@CBuffer@D3DXCore@@SGJKPAPAV12@@Z:near
extern _D3DXFindShaderComment@16:near
public _D3DXGetShaderDebugInfo@8
public loc_766002
public loc_76600c
public loc_766013
public loc_76604b
public loc_76604e
public loc_766081
public loc_766083
.text segment byte public use32 'CODE'
_D3DXGetShaderDebugInfo@8:
push ebp
mov ebp, esp
sub esp, 02Ch
push ebx
mov ebx, dword ptr [ebp + 0Ch]
test ebx, ebx
je short loc_766002
and dword ptr [ebx], 0
loc_766002:
cmp dword ptr [ebp + 8], 0
je short loc_76600c
test ebx, ebx
jne short loc_766013
loc_76600c:
mov eax, 08876086Ch
jmp short loc_766083
loc_766013:
lea eax, [ebp + 8]
push eax
lea eax, [ebp - 4]
push eax
push 047554244h
push dword ptr [ebp + 8]
call near ptr _D3DXFindShaderComment@16
test eax, eax
jl short loc_766083
cmp eax, 1
push esi
push edi
jne short loc_76604b
push 0Ah
pop ecx
xor eax, eax
lea edi, [ebp - 02Ch]
rep stosd
push 028h
pop eax
mov dword ptr [ebp - 02Ch], eax
lea esi, [ebp - 02Ch]
mov dword ptr [ebp + 8], eax
jmp short loc_76604e
loc_76604b:
mov esi, dword ptr [ebp - 4]
loc_76604e:
lea eax, [ebp + 0Ch]
push eax
push dword ptr [ebp + 8]
call near ptr ?Create@CBuffer@D3DXCore@@SGJKPAPAV12@@Z
test eax, eax
jl short loc_766081
mov eax, dword ptr [ebp + 0Ch]
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 0Ch]
mov ecx, dword ptr [ebp + 8]
mov edi, eax
mov eax, ecx
shr ecx, 2
rep movsd
mov ecx, eax
and ecx, 3
rep movsb
mov eax, dword ptr [ebp + 0Ch]
mov dword ptr [ebx], eax
xor eax, eax
loc_766081:
pop edi
pop esi
loc_766083:
pop ebx
leave
ret 8
.text ends
end
