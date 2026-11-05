.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _g_Targets:byte
extern unk_875418:byte
public _D3DXGetTargetDescByName@12
public loc_76609a
public loc_7660a3
public loc_7660b4
public loc_7660d2
public loc_7660d6
public loc_7660db
public loc_7660e6
public loc_7660e9
public loc_7660f0
public loc_7660f5
public loc_7660f8
public loc_7660fc
public loc_766120
.text segment byte public use32 'CODE'
_D3DXGetTargetDescByName@12:
push ebp
mov ebp, esp
push ecx
xor edx, edx
cmp dword ptr [ebp + 8], edx
jne short loc_76609a
mov eax, 08876086Ch
jmp short loc_7660f8
loc_76609a:
push 026h
pop eax
push ebx
push esi
mov dword ptr [ebp - 4], eax
push edi
loc_7660a3:
mov edi, dword ptr [ebp + 8]
add eax, edx
shr eax, 1
lea ecx, [eax + eax*2]
mov esi, dword ptr [ecx*4 + _g_Targets]
loc_7660b4:
mov bl, byte ptr [esi]
mov cl, bl
cmp bl, byte ptr [edi]
jne short loc_7660d6
test cl, cl
je short loc_7660d2
mov bl, byte ptr [esi + 1]
mov cl, bl
cmp bl, byte ptr [edi + 1]
jne short loc_7660d6
inc esi
inc esi
inc edi
inc edi
test cl, cl
jne short loc_7660b4
loc_7660d2:
xor ecx, ecx
jmp short loc_7660db
loc_7660d6:
sbb ecx, ecx
sbb ecx, -1
loc_7660db:
test ecx, ecx
je short loc_7660fc
jge short loc_7660e6
lea edx, [eax + 1]
jmp short loc_7660e9
loc_7660e6:
mov dword ptr [ebp - 4], eax
loc_7660e9:
mov eax, dword ptr [ebp - 4]
cmp edx, eax
jb short loc_7660a3
loc_7660f0:
mov eax, 080004005h
loc_7660f5:
pop edi
pop esi
pop ebx
loc_7660f8:
leave
ret 0Ch
loc_7660fc:
lea eax, [eax + eax*2]
shl eax, 2
mov ecx, dword ptr [eax + unk_875418]
and ecx, dword ptr [ebp + 0Ch]
cmp ecx, dword ptr [ebp + 0Ch]
jne short loc_7660f0
mov edi, dword ptr [ebp + 010h]
test edi, edi
je short loc_766120
lea esi, [eax + _g_Targets]
movsd
movsd
movsd
loc_766120:
xor eax, eax
jmp short loc_7660f5
.text ends
end
