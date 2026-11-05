.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?Error@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ:near
extern ?FindDefine@CPreProcessor@D3DXShader@@IAEHPBDPAPAVCNode@2@1@Z:near
extern aFunctionalDefi:byte
public ?UintDefine@CPreProcessor@D3DXShader@@IAEIPBD@Z
public loc_76cc82
public loc_76cc85
public loc_76cc8a
public loc_76cc91
public loc_76cc95
.text segment byte public use32 'CODE'
?UintDefine@CPreProcessor@D3DXShader@@IAEIPBD@Z:
push ebp
mov ebp, esp
push ecx
push esi
lea eax, [ebp - 4]
push eax
lea eax, [ebp + 8]
push eax
push dword ptr [ebp + 8]
mov esi, ecx
call near ptr ?FindDefine@CPreProcessor@D3DXShader@@IAEHPBDPAPAVCNode@2@1@Z
test eax, eax
je short loc_76cc91
cmp dword ptr [ebp + 8], 0
je short loc_76cc8a
push offset aFunctionalDefi
lea eax, [esi + 060h]
push 05EDh
push eax
add esi, 4
push esi
call near ptr ?Error@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ
add esp, 010h
loc_76cc82:
xor eax, eax
inc eax
loc_76cc85:
pop esi
leave
ret 4
loc_76cc8a:
mov eax, dword ptr [ebp - 4]
test eax, eax
jne short loc_76cc95
loc_76cc91:
xor eax, eax
jmp short loc_76cc85
loc_76cc95:
cmp dword ptr [eax + 0Ch], 0
jne short loc_76cc82
mov ecx, dword ptr [eax + 010h]
cmp ecx, 2
jl short loc_76cc82
cmp ecx, 4
jg short loc_76cc82
mov eax, dword ptr [eax + 018h]
jmp short loc_76cc85
.text ends
end
