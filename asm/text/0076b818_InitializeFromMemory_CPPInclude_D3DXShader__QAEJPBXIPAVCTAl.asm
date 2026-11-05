.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?Initialize@CTokenize@D3DXShader@@QAEJPBXIPBDIPAVCTAlloc@2@PAVCTErrors@2@@Z:near
public ?InitializeFromMemory@CPPInclude@D3DXShader@@QAEJPBXIPAVCTAlloc@2@PAVCTErrors@2@@Z
public loc_76b82f
public loc_76b84e
.text segment byte public use32 'CODE'
?InitializeFromMemory@CPPInclude@D3DXShader@@QAEJPBXIPAVCTAlloc@2@PAVCTErrors@2@@Z:
mov eax, dword ptr [esp + 8]
test eax, eax
mov edx, dword ptr [esp + 4]
je short loc_76b82f
test edx, edx
jne short loc_76b82f
mov eax, 08876086Ch
jmp short loc_76b84e
loc_76b82f:
push dword ptr [esp + 010h]
mov dword ptr [ecx + 064h], edx
push dword ptr [esp + 010h]
mov dword ptr [ecx + 068h], eax
push 1
push 0
push eax
push edx
call near ptr ?Initialize@CTokenize@D3DXShader@@QAEJPBXIPBDIPAVCTAlloc@2@PAVCTErrors@2@@Z
test eax, eax
jl short loc_76b84e
xor eax, eax
loc_76b84e:
ret 010h
.text ends
end
