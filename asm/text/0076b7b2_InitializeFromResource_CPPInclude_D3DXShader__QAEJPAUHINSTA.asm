.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?Error@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ:near
extern ?Initialize@CTokenize@D3DXShader@@QAEJPBXIPBDIPAVCTAlloc@2@PAVCTErrors@2@@Z:near
extern ?Open@CResource@D3DXCore@@QAEJPAUHINSTANCE__@@PBXHH@Z:near
extern aFailedToOpenRe:byte
public ?InitializeFromResource@CPPInclude@D3DXShader@@QAEJPAUHINSTANCE__@@PBXHPAVCTAlloc@2@PAVCTErrors@2@@Z
public loc_76b7ed
public loc_76b812
.text segment byte public use32 'CODE'
?InitializeFromResource@CPPInclude@D3DXShader@@QAEJPAUHINSTANCE__@@PBXHPAVCTAlloc@2@PAVCTErrors@2@@Z:
push ebp
mov ebp, esp
push ebx
push esi
push dword ptr [ebp + 010h]
mov esi, ecx
push 0
push dword ptr [ebp + 0Ch]
lea ecx, [esi + 04Ch]
push dword ptr [ebp + 8]
call near ptr ?Open@CResource@D3DXCore@@QAEJPAUHINSTANCE__@@PBXHH@Z
mov ebx, eax
test ebx, ebx
jge short loc_76b7ed
push offset aFailedToOpenRe
push 05E8h
push 0
push dword ptr [ebp + 018h]
call near ptr ?Error@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ
add esp, 010h
mov eax, ebx
jmp short loc_76b812
loc_76b7ed:
push dword ptr [ebp + 018h]
mov ecx, dword ptr [esi + 054h]
push dword ptr [ebp + 014h]
mov eax, dword ptr [esi + 050h]
push 1
push 0
push ecx
mov dword ptr [esi + 068h], ecx
push eax
mov ecx, esi
mov dword ptr [esi + 064h], eax
call near ptr ?Initialize@CTokenize@D3DXShader@@QAEJPBXIPBDIPAVCTAlloc@2@PAVCTErrors@2@@Z
test eax, eax
jl short loc_76b812
xor eax, eax
loc_76b812:
pop esi
pop ebx
pop ebp
ret 014h
.text ends
end
