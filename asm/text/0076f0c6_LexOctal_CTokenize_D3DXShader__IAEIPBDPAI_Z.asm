.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?Error@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ:near
extern aOctalValueTrun:byte
public ?LexOctal@CTokenize@D3DXShader@@IAEIPBDPAI@Z
public loc_76f0e8
public loc_76f0fe
public loc_76f106
public loc_76f10a
public loc_76f113
public loc_76f133
public loc_76f13a
public loc_76f13c
.text segment byte public use32 'CODE'
?LexOctal@CTokenize@D3DXShader@@IAEIPBDPAI@Z:
push ebp
mov ebp, esp
push ecx
push ebx
mov ebx, dword ptr [ebp + 8]
push edi
mov edi, dword ptr [ecx + 4]
cmp ebx, edi
mov dword ptr [ebp - 4], ecx
jae short loc_76f13a
cmp byte ptr [ebx], 030h
jne short loc_76f13a
push esi
xor eax, eax
xor ecx, ecx
lea esi, [ebx + 1]
jmp short loc_76f106
loc_76f0e8:
mov dl, byte ptr [esi]
cmp dl, 030h
jl short loc_76f10a
cmp dl, 037h
jg short loc_76f10a
test eax, 0E0000000h
je short loc_76f0fe
xor ecx, ecx
inc ecx
loc_76f0fe:
movsx edx, dl
lea eax, [edx + eax*8 - 030h]
inc esi
loc_76f106:
cmp esi, edi
jb short loc_76f0e8
loc_76f10a:
mov edx, dword ptr [ebp + 0Ch]
test edx, edx
je short loc_76f113
mov dword ptr [edx], eax
loc_76f113:
test ecx, ecx
je short loc_76f133
mov eax, dword ptr [ebp - 4]
push offset aOctalValueTrun
push 03EBh
lea ecx, [eax + 8]
push ecx
push dword ptr [eax + 030h]
call near ptr ?Error@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ
add esp, 010h
loc_76f133:
mov eax, esi
sub eax, ebx
pop esi
jmp short loc_76f13c
loc_76f13a:
xor eax, eax
loc_76f13c:
pop edi
pop ebx
leave
ret 8
.text ends
end
