.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?Error@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ:near
extern aInternalErrorP:byte
public ?NonNull@CAssembler@D3DXShader@@IAEPAVCNode@2@PAV32@@Z
public loc_76fc5c
public loc_76fc62
.text segment byte public use32 'CODE'
?NonNull@CAssembler@D3DXShader@@IAEPAVCNode@2@PAV32@@Z:
mov eax, dword ptr [esp + 4]
test eax, eax
push esi
mov esi, ecx
jne short loc_76fc62
push edi
xor edi, edi
inc edi
cmp dword ptr [esi + 04Ch], eax
jne short loc_76fc5c
push offset aInternalErrorP
push eax
lea eax, [esi + 010h]
push eax
push dword ptr [esi]
call near ptr ?Error@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ
add esp, 010h
mov dword ptr [esi + 04Ch], edi
loc_76fc5c:
mov dword ptr [esi + 050h], edi
xor eax, eax
pop edi
loc_76fc62:
pop esi
ret 4
.text ends
end
