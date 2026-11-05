.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?Initialize@CTokenize@D3DXShader@@QAEJPBXIPBDIPAVCTAlloc@2@PAVCTErrors@2@@Z
public loc_76e6ae
public loc_76e6ba
public loc_76e6bc
public loc_76e6c4
public loc_76e6e4
public loc_76e6e9
.text segment byte public use32 'CODE'
?Initialize@CTokenize@D3DXShader@@QAEJPBXIPBDIPAVCTAlloc@2@PAVCTErrors@2@@Z:
push ebp
mov ebp, esp
cmp dword ptr [ebp + 018h], 0
push ebx
push esi
je short loc_76e6e4
mov ebx, dword ptr [ebp + 01Ch]
test ebx, ebx
je short loc_76e6e4
mov eax, dword ptr [ebp + 0Ch]
cmp eax, -1
mov esi, dword ptr [ebp + 8]
jne short loc_76e6bc
test esi, esi
je short loc_76e6ba
mov eax, esi
push edi
lea edi, [eax + 1]
loc_76e6ae:
mov dl, byte ptr [eax]
inc eax
test dl, dl
jne short loc_76e6ae
sub eax, edi
pop edi
jmp short loc_76e6bc
loc_76e6ba:
xor eax, eax
loc_76e6bc:
test esi, esi
jne short loc_76e6c4
test eax, eax
jne short loc_76e6e4
loc_76e6c4:
mov dword ptr [ecx], esi
add esi, eax
mov eax, dword ptr [ebp + 010h]
mov dword ptr [ecx + 018h], eax
mov eax, dword ptr [ebp + 014h]
mov dword ptr [ecx + 01Ch], eax
mov eax, dword ptr [ebp + 018h]
mov dword ptr [ecx + 02Ch], eax
mov dword ptr [ecx + 4], esi
mov dword ptr [ecx + 030h], ebx
xor eax, eax
jmp short loc_76e6e9
loc_76e6e4:
mov eax, 080004005h
loc_76e6e9:
pop esi
pop ebx
pop ebp
ret 018h
.text ends
end
